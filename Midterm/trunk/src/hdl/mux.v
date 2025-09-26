module mux #(parameter N = 1) (
    input sel,
    input [N-1:0] a, b,
    output [N-1:0] out
);
    assign out = sel ? b : a;
endmodule
