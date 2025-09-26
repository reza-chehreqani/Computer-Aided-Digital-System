module maclauren #(parameter OUTPUT_WIDTH = 32) (
    input clk, rst, start,
    input [2:0] N,
    input [7:0] X,
    output [31:0] Y,
    output valid, ready, overflow, error
);
    wire c_reset, c_reset_N, c_read_N;
    datapath dp(
        clk, c_reset, c_reset_N, c_read_N, N, {X, 24'b0},
        Y, ready, overflow, valid, error
    );
    controller ctrl(
        clk, rst, start,
        c_reset, c_reset_N, c_read_N
    );
endmodule
