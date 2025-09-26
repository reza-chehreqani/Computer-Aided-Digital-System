module register #(parameter N) (
    input clk, reset, 
    input [N-1:0] d,
    output reg [N-1:0] q
);
    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end
endmodule

module register_en #(parameter N) (
    input clk, reset, enable,
    input [N-1:0] d,
    output reg [N-1:0] q
);
    always @(posedge clk) begin
        if (reset)
            q <= 0;
        else if(enable)
            q <= d;
    end
endmodule