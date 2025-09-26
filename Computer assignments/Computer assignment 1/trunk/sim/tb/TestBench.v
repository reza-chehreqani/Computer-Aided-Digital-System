module TestBench;
    reg clk = 1;
    reg rst = 1;
    reg start = 0;
    wire done;
    
    TopModule uut(clk, rst, start, done);

    initial begin
        forever #5 clk = ~clk;
    end

    initial begin
        #13 rst = 0;
        start = 1;
        #20 start = 0;
        #2000 $stop;
    end
endmodule
