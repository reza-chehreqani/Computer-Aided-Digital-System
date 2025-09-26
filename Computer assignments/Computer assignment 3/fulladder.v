module full_adder(
    input wire a,      // Input bit A
    input wire b,      // Input bit B
    input wire cin,    // Carry input
    output wire sum,   // Sum output
    output wire cout   // Carry output
);
    assign {cout, sum} = a + b + cin;
endmodule
