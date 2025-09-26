module datapath (
    input clk, in_reset, in_reset_N, in_read_N,
    input [2:0] in_N,
    input [31:0] in_x,
    output [31:0] out_y,
    output out_ready, out_ovf, out_valid, out_error
);
    wire [2:0] N;
    register_en #(3) N_reg(clk, in_reset_N, in_read_N, in_N, N);

    wire [0:3] cl_y;
    decoder cl_y_decoder(N[1:0], cl_y);

    parameter STAGES = 4;
    parameter [31:0] COEFF[1:8] = {
        32'b01111111111111111111111111111111, // +1
        32'b11000000000000000000000000000000, // -1/2
        32'b00101010101010101010101010101010, // +1/3
        32'b11100000000000000000000000000000, // -1/4
        32'b00011001100110011001100110011001, // +1/5
        32'b11101010101010101010101010101010, // -1/6
        32'b00010010010010010010010010010010, // +1/7
        32'b11110000000000000000000000000000  // -1/8
    };

    wire st_sel[0:STAGES], st_ovf[0:STAGES], st_valid[0:STAGES];
    wire [0:3] st_cl_y[0:STAGES];
    wire [31:0] st_x[0:STAGES], st_y[0:STAGES];

    assign st_y[0] = st_y[STAGES];
    mux #(32) x_mux(st_sel[STAGES], in_x, st_x[STAGES], st_x[0]);
    mux sel_mux(st_sel[STAGES], N[2], 1'b0, st_sel[0]);
    mux #(4) cl_y_mux(st_sel[STAGES], cl_y, 4'b0, st_cl_y[0]);
    mux ovf_mux(st_sel[STAGES], 1'b0, st_ovf[STAGES], st_ovf[0]);
    mux valid_mux(st_sel[STAGES], ~N[2], 1'b1, st_valid[0]);

    genvar i;
    generate
        for (i = 0; i < 4; i = i + 1) begin : gen_st
            stage #(i) st(
                clk, in_reset,
                st_sel[i], st_ovf[i], st_valid[i], st_cl_y[i], st_x[i], st_y[i],
                COEFF[4-i], COEFF[8-i],
                st_sel[i+1], st_ovf[i+1], st_valid[i+1], st_cl_y[i+1], st_x[i+1], st_y[i+1]
            );
        end
    endgenerate

    assign out_y = st_y[STAGES];
    assign out_ready = ~st_sel[STAGES] & ~in_reset;
    assign out_ovf = st_valid[STAGES] & st_ovf[STAGES];
    assign out_valid = st_valid[STAGES] & ~st_ovf[STAGES];
    assign out_error = st_valid[STAGES] & st_x[STAGES][31] & ~|st_x[STAGES][30:0];
endmodule