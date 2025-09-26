module InRam (
    input wire clk, rst,
    input wire [2:0] addr,
    output reg [15:0] doutA, doutB
);
    reg [15:0] memory [0:15];
    initial begin
        $readmemb("file/data_input.txt", memory);
    end

    integer i;
    always @(posedge clk) begin
        doutA <= memory[{addr, 1'b0}];
        doutB <= memory[{addr, 1'b1}];
    end
endmodule

module OutRam (
    input wire clk, rst, we,
    input wire [2:0] addr,
    input wire [31:0] din
);
    reg [31:0] memory [0:7];
    integer i, file;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) begin
                memory[i] <= 32'b0;
            end
            $fclose($fopen("file/data_output.txt", "w"));
        end else if (we) begin
            memory[addr] <= din;

            file = $fopen("file/data_output.txt", "a");
            $fwrite(file, "%h\n", din);
            $fclose(file);
        end
    end
endmodule
