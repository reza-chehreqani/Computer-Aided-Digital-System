module TopModule(
    input wire clk, rst, start,
    output wire done
);
    wire ld_a, ld_b, shift_en_a, shift_en_b, ld_res, shift_en_res,
        cnt_en_a, cnt_en_b, cnt_clean_a, cnt_clean_b, cnt_clean, cnt_en,
        co_A, co_B, co, mostA, mostB, we;
    wire [2:0] addr;
    wire [15:0] A, B;
    wire [31:0] res;

    InRam in_ram(clk, rst, addr, A, B);

    DataPath dp(clk, rst, ld_a, ld_b, shift_en_a, shift_en_b, ld_res, shift_en_res,
        cnt_en_a, cnt_en_b, cnt_clean_a, cnt_clean_b, cnt_clean, cnt_en,
        A, B, res, addr, co_A, co_B, co, mostA, mostB);

    Controller ctrl(clk, rst, mostA, mostB, co_A, co_B, start, co,
        done, cnt_clean, ld_a, ld_b, cnt_clean_a, 
        cnt_clean_b, shift_en_a, cnt_en_a, shift_en_b, cnt_en_b, 
        ld_res, shift_en_res, cnt_en, we);

    OutRam out_ram(clk, rst, we, addr, res);

endmodule