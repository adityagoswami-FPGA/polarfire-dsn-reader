module start_sync (
    input  wire clk,
    input  wire resetn,
    input  wire start_in,
    (* syn_preserve = 1, syn_async_reg = 1 *) output reg start_out
);
    (* syn_preserve = 1, syn_async_reg = 1 *) reg start_meta;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            start_meta <= 1'b0;
            start_out  <= 1'b0;
        end else begin
            start_meta <= start_in;
            start_out  <= start_meta;
        end
    end
endmodule
