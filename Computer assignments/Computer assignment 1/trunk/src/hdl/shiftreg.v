module shiftReg16 (
    input wire clk,               
    input wire rst,               
    input wire shift_en,          
    input wire ld,                
    input wire [15:0] parInp,     
    output reg [15:0] parOut 
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            parOut <= 16'b0;
        end else if (ld) begin
            parOut <= parInp;
        end else if (shift_en) begin
            parOut <= {parOut[14:0], 1'b0};
        end
    end
endmodule


module shiftReg32 (
    input wire clk,
    input wire rst,
    input wire shift_en,
    input wire ld,
    input wire [31:0] parInp,
    output reg [31:0] parOut     
);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            parOut <= 32'b0;
        end else if (ld) begin
            parOut <= parInp;
        end else if (shift_en) begin
            parOut <= {parOut[30:0], 1'b0};
        end
    end
endmodule
