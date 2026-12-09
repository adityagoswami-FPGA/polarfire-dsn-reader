// Private reuse of the original initiator, extended with a wait-state watchdog.
module snvm_apb3_master #(
    parameter [31:0] MAX_WAIT_CYCLES = 32'd40000000
)(
    input  wire        clk,
    input  wire        resetn,
    input  wire        request,
    input  wire        req_write,
    input  wire [31:0] req_addr,
    input  wire [31:0] req_wdata,
    output reg         done,
    output reg  [31:0] read_data,
    output reg         apb_error,
    output reg         apb_timeout,
    output wire        busy,
    output wire        APBS_PSEL,
    output wire        APBS_PENABLE,
    output wire        APBS_PWRITE,
    output wire [31:0] APBS_PADDR,
    output wire [31:0] APBS_PWDATA,
    input  wire [31:0] APBS_PRDATA,
    input  wire        APBS_PREADY,
    input  wire        APBS_PSLVERR
);
    localparam [1:0] IDLE=0, SETUP=1, ACCESS=2, RESPONSE=3;
    reg [1:0] state;
    reg saved_write;
    reg [31:0] saved_addr, saved_wdata, wait_count;
    reg timed_out;

    assign busy = (state != IDLE);
    assign APBS_PSEL = (state == SETUP || state == ACCESS);
    assign APBS_PENABLE = (state == ACCESS);
    assign APBS_PWRITE = saved_write;
    assign APBS_PADDR = saved_addr;
    assign APBS_PWDATA = saved_wdata;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            state <= IDLE;
            saved_write <= 0; saved_addr <= 0; saved_wdata <= 0;
            wait_count <= 0; timed_out <= 0;
            done <= 0; read_data <= 0; apb_error <= 0; apb_timeout <= 0;
        end else begin
            done <= 1'b0;
            case (state)
                IDLE: if (request) begin
                    saved_write <= req_write;
                    saved_addr <= req_addr;
                    saved_wdata <= req_wdata;
                    wait_count <= 0; timed_out <= 0;
                    apb_error <= 0; apb_timeout <= 0;
                    state <= SETUP;
                end
                SETUP: state <= ACCESS;
                ACCESS: begin
                    if (APBS_PREADY) begin
                        if (timed_out) state <= IDLE;
                        else begin
                            if (!saved_write) read_data <= APBS_PRDATA;
                            apb_error <= APBS_PSLVERR;
                            state <= RESPONSE;
                        end
                    end else if (!timed_out) begin
                        if (MAX_WAIT_CYCLES == 0 || wait_count >= MAX_WAIT_CYCLES-1) begin
                            timed_out <= 1'b1;
                            apb_timeout <= 1'b1;
                            done <= 1'b1;
                            // APB forbids cancelling an ACCESS without PREADY.
                            // Report once, but hold the bus until completion/reset.
                        end else wait_count <= wait_count + 1'b1;
                    end
                end
                RESPONSE: begin done <= 1'b1; state <= IDLE; end
                default: state <= IDLE;
            endcase
        end
    end
endmodule
