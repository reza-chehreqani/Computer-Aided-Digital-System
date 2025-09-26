module stage #(parameter STAGE_NUM) (
    input clk, reset, in_sel, in_ovf, in_valid,
    input [0:3] in_cl_y,
    input [31:0] in_x, in_y, coeff_0, coeff_1,
    output out_sel, out_ovf, out_valid,
    output [0:3] out_cl_y,
    output [31:0] out_x, out_y
);
    parameter CL_Y_NUM = 3 - STAGE_NUM;

    wire reg_sel, reg_ovf, reg_valid;
    wire [0:3] reg_cl_y;
    wire [31:0] reg_x, reg_y;

    register #(32) stage_y_reg(
        clk, reset | in_cl_y[CL_Y_NUM],
        in_y,
        reg_y
    );
    register #(39) stage_reg(
        clk, reset,
        {in_sel, in_ovf, in_valid, in_cl_y, in_x},
        {reg_sel, reg_ovf, reg_valid, reg_cl_y, reg_x}
    );

    wire ovf;
    wire [31:0] coeff, y_coeff_sum;

    mux #(32) coeff_mux(reg_sel, coeff_0, coeff_1, coeff);
    adder coeff_adder(reg_y, coeff, y_coeff_sum);
    mult mult(y_coeff_sum, reg_x, out_y, ovf);

    assign out_x = reg_x;
    assign out_sel = reg_sel;
    assign out_cl_y = reg_cl_y;
    assign out_ovf = reg_ovf | ovf;
    assign out_valid = reg_valid;
endmodule