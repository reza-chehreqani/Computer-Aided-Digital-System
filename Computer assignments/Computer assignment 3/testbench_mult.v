module test_multiplier_gpt;
    reg [7:0] A, B;            // Input operands (8-bit each)
    wire [15:0] P;             // 16-bit output product

    // Instantiate the multiplier
    multiplier_8x8 uut (
        .A(A),
        .B(B),
        .P(P)
    );

    initial begin
        // Test Case 0: Multiply 15 * 15
        A = 8'b00000001;
        B = 8'b00000001;
        #10;  // Wait for 10 time units
        $display("A = %d, B = %d, Product = %d", A, B, P);


        // Test Case 1: Multiply 15 * 15
        A = 8'b00001111;
        B = 8'b00001111;
        #10;  // Wait for 10 time units
        $display("A = %d, B = %d, Product = %d", A, B, P);

        // Test Case 2: Multiply 3 * 7
        A = 8'b00000011;
        B = 8'b00000111;
        #10;
        $display("A = %d, B = %d, Product = %d", A, B, P);

        // Test Case 3: Multiply 100 * 25
        A = 8'b01100100;
        B = 8'b00011001;
        #10;
        $display("A = %d, B = %d, Product = %d", A, B, P);

        // Test Case 4: Multiply 0 * 0
        A = 8'b00000000;
        B = 8'b00000000;
        #10;
        $display("A = %d, B = %d, Product = %d", A, B, P);

        // Test Case 5: Multiply 255 * 255 (Maximum value)
        A = 8'b11111111;
        B = 8'b11111111;
        #10;
        $display("A = %d, B = %d, Product = %d", A, B, P);

        $stop;  // End simulation
    end
endmodule
