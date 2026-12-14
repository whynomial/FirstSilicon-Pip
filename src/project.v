// First Silicon | Whynomial | Pip half adder
`default_nettype none

module tt_um_whynomial_pip (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    wire a = ui_in[0];
    wire b = ui_in[1];
    wire sum = a ^ b;
    wire carry = a & b;
    assign uo_out = {6'b0, carry, sum};
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;
    wire _unused = &{ui_in[7:2], uio_in, ena, clk, rst_n, 1'b0};
endmodule

`default_nettype wire
