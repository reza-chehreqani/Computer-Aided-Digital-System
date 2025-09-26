module decoder (
    input [1:0] in,
    output [0:3] out
);
    assign out = 4'b1000 >> in;
endmodule
