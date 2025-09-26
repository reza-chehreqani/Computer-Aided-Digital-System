module mult (
    input [31:0] a, b,
    output [31:0] out,
    output ovf
);
    wire signed [16:0] aa = a[31:15], bb = b[31:15];
    wire [33:0] product = aa * bb;
    assign out = product[31:0];

    assign ovf = |product[33:31] & ~&product[33:31];
endmodule
