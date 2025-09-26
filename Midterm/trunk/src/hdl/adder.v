module adder (
    input signed [31:0] a, b,
    output [31:0] out
    // output ovf
);
    wire [32:0] sum = a + b;
    assign out = sum[32:1];
    // assign ovf = (a[1] & b[1] & ~sum[1]) | (~a[1] & ~b[1] & sum[1]);
endmodule
