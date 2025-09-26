module register1 (
    input wire clk,       
    input wire rst,       
    input wire en, clean,     
    input wire d,       
    output reg q           
);

    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= 1'b0;
        else if (clean)    
            q <= 1'b0;
        else if (en) begin
            q <= d;        
        end
    end
endmodule
