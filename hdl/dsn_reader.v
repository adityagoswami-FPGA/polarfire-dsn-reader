// DS50003177D (Libero 2025.2): sections 1.2.1, 3.2 and register table 5-1.
// A read-only service needs no mailbox input count, descriptor or data writes.
module dsn_reader #(
    parameter [31:0] MAX_POLLS = 32'd5000000,
    parameter [31:0] MAX_APB_WAIT_CYCLES = 32'd40000000
)(
    input  wire         clk,
    input  wire         resetn,
    input  wire         start,
    (* syn_preserve = 1, syn_keep = 1 *) output reg busy,
    output reg          done,
    output reg          pass,
    (* syn_preserve = 1, syn_keep = 1 *) output reg fail,
    (* syn_preserve = 1, syn_keep = 1 *) output reg [127:0] dsn,
    (* syn_preserve = 1, syn_keep = 1 *) output reg [15:0] service_status,
    (* syn_preserve = 1, syn_keep = 1 *) output reg [7:0] error_code,
    output wire         APBS_PSEL,
    output wire         APBS_PENABLE,
    output wire         APBS_PWRITE,
    output wire [31:0]  APBS_PADDR,
    output wire [31:0]  APBS_PWDATA,
    input  wire [31:0]  APBS_PRDATA,
    input  wire         APBS_PREADY,
    input  wire         APBS_PSLVERR
) /* synthesis syn_noprune=1 syn_hier="hard" */;
    localparam [31:0] SYS_SERV_CMD=32'h04, SYS_SERV_STAT=32'h08,
        SYS_SERV_REQ=32'h0c, MBX_RCNT=32'h18, MBX_RADRDESC=32'h20,
        MBX_RDATA=32'h2c, SYS_SERV_USER=32'h30;
    localparam [2:0] CMD=0, COUNT=1, ADDRESS=2, REQUEST=3,
        POLL_VALID=4, READ_WORD=5, POLL_BUSY=6, STATUS=7;
    localparam [1:0] IDLE=0, ISSUE=1, WAIT_APB=2, HANDLE=3;
    localparam [7:0] ERR_SERVICE=8'h01, ERR_POLL_TIMEOUT=8'h04,
        ERR_COMMAND=8'h05, ERR_APB=8'h06, ERR_INCOMPLETE=8'h07,
        ERR_APB_TIMEOUT=8'h09;

    reg [1:0] state;
    reg [2:0] stage, received_words;
    reg [31:0] poll_count;
    reg start_d;
    reg apb_req, apb_req_write;
    reg [31:0] apb_req_addr, apb_req_wdata;
    wire apb_done, apb_error, apb_timeout, apb_busy;
    wire [31:0] apb_read_data;

    snvm_apb3_master #(.MAX_WAIT_CYCLES(MAX_APB_WAIT_CYCLES)) u_master (
        .clk(clk), .resetn(resetn), .request(apb_req),
        .req_write(apb_req_write), .req_addr(apb_req_addr),
        .req_wdata(apb_req_wdata), .done(apb_done), .read_data(apb_read_data),
        .apb_error(apb_error), .apb_timeout(apb_timeout), .busy(apb_busy),
        .APBS_PSEL(APBS_PSEL), .APBS_PENABLE(APBS_PENABLE),
        .APBS_PWRITE(APBS_PWRITE), .APBS_PADDR(APBS_PADDR),
        .APBS_PWDATA(APBS_PWDATA), .APBS_PRDATA(APBS_PRDATA),
        .APBS_PREADY(APBS_PREADY), .APBS_PSLVERR(APBS_PSLVERR)
    );

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            state <= IDLE; stage <= CMD; received_words <= 0;
            poll_count <= 0; start_d <= 0;
            apb_req <= 0; apb_req_write <= 0;
            apb_req_addr <= 0; apb_req_wdata <= 0;
            busy <= 0; done <= 0; pass <= 0; fail <= 0;
            dsn <= 0; service_status <= 0; error_code <= 0;
        end else begin
            start_d <= start;
            apb_req <= 1'b0;
            case (state)
                IDLE: if (start && !start_d && !apb_busy) begin
                    busy <= 1; done <= 0; pass <= 0; fail <= 0;
                    dsn <= 0; service_status <= 0; error_code <= 0;
                    received_words <= 0; poll_count <= 0;
                    stage <= CMD; state <= ISSUE;
                end
                ISSUE: begin
                    apb_req <= 1;
                    apb_req_write <= 1;
                    apb_req_wdata <= 0;
                    case (stage)
                        CMD: apb_req_addr <= SYS_SERV_CMD;
                        COUNT: begin apb_req_addr <= MBX_RCNT; apb_req_wdata <= 4; end
                        ADDRESS: apb_req_addr <= MBX_RADRDESC;
                        REQUEST: begin apb_req_addr <= SYS_SERV_REQ; apb_req_wdata <= 1; end
                        POLL_VALID, POLL_BUSY: begin
                            apb_req_addr <= SYS_SERV_USER; apb_req_write <= 0;
                        end
                        READ_WORD: begin apb_req_addr <= MBX_RDATA; apb_req_write <= 0; end
                        STATUS: begin apb_req_addr <= SYS_SERV_STAT; apb_req_write <= 0; end
                    endcase
                    state <= WAIT_APB;
                end
                WAIT_APB: if (apb_done) begin
                    if (apb_error || apb_timeout) begin
                        busy <= 0; done <= 1; fail <= 1;
                        error_code <= apb_timeout ? ERR_APB_TIMEOUT : ERR_APB;
                        state <= IDLE;
                    end else state <= HANDLE;
                end
                HANDLE: begin
                    state <= ISSUE;
                    case (stage)
                        CMD: stage <= COUNT;
                        COUNT: stage <= ADDRESS;
                        ADDRESS: stage <= REQUEST;
                        REQUEST: begin stage <= POLL_VALID; poll_count <= 0; end
                        POLL_VALID, POLL_BUSY: begin
                            if (apb_read_data[2]) begin
                                busy <= 0; done <= 1; fail <= 1;
                                error_code <= ERR_COMMAND; state <= IDLE;
                            end else if (stage == POLL_VALID && apb_read_data[1]) begin
                                stage <= READ_WORD; poll_count <= 0;
                            end else if (!apb_read_data[0]) begin
                                // A failed service may finish without delivering four words.
                                stage <= STATUS;
                            end else if (MAX_POLLS == 0 || poll_count >= MAX_POLLS-1) begin
                                busy <= 0; done <= 1; fail <= 1;
                                error_code <= ERR_POLL_TIMEOUT; state <= IDLE;
                            end else poll_count <= poll_count + 1'b1;
                        end
                        READ_WORD: begin
                            // First returned word is bits [31:0], in mailbox byte order.
                            dsn[received_words*32 +: 32] <= apb_read_data;
                            received_words <= received_words + 1'b1;
                            poll_count <= 0;
                            stage <= (received_words == 3) ? POLL_BUSY : POLL_VALID;
                        end
                        STATUS: begin
                            service_status <= apb_read_data[15:0];
                            busy <= 0; done <= 1; state <= IDLE;
                            if (apb_read_data[15:0] != 0) begin
                                fail <= 1; error_code <= ERR_SERVICE;
                            end else if (received_words != 4) begin
                                fail <= 1; error_code <= ERR_INCOMPLETE;
                            end else pass <= 1;
                        end
                    endcase
                end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
