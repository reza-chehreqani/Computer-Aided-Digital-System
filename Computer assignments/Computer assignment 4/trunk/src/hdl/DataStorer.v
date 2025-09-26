module DataStorer #(
    parameter IFMap_WIDTH,
    parameter IFMap_ADDR_WIDTH, FILTER_ADDR_WIDTH,
    parameter PAR_OUT
) (
    input clk, rstn,
    input done,
    input [IFMap_WIDTH - 1 : 0] Psum,
    input Psum_buff_ren,
    output stall,
    output [PAR_OUT * IFMap_WIDTH - 1 : 0] OutputPsum,
    output Psum_buff_valid
);
    wire Psum_buff_ready, Psum_buff_wen;

    FIFO #(    
        .ADDR_WIDTH(IFMap_ADDR_WIDTH + FILTER_ADDR_WIDTH),
        .DATA_WIDTH(IFMap_WIDTH),
        .PAR_WRITE(1),
        .PAR_READ(PAR_OUT)
    ) PsumBuff (
        .clk(clk),
        .rstn(rstn),
        .ren(Psum_buff_ren),
        .wen(Psum_buff_wen),
        .din(Psum),
        .dout(OutputPsum),
        .ready(Psum_buff_ready),
        .valid(Psum_buff_valid)
    );

    WriteController PsumWriteCtrl (
        .done(done), .ready(Psum_buff_ready),
        .stall(stall), .wen(Psum_buff_wen)
    );
endmodule


module tb_data_storer;
    parameter IFMap_WIDTH = 8;
    parameter IFMap_ADDR_WIDTH = 1;
    parameter FILTER_ADDR_WIDTH = 1;
    parameter PAR_OUT = 1;

    reg clk;
    reg rstn;
    reg done;
    reg [IFMap_WIDTH - 1 : 0] Psum;
    reg Psum_buff_ren;

    wire stall;
    wire [PAR_OUT * IFMap_WIDTH - 1 : 0] OutputPsum;
    wire Psum_buff_valid;

    DataStorer #(
        .IFMap_WIDTH(IFMap_WIDTH),
        .IFMap_ADDR_WIDTH(IFMap_ADDR_WIDTH),
        .FILTER_ADDR_WIDTH(FILTER_ADDR_WIDTH),
        .PAR_OUT(PAR_OUT)
    ) dut (
        .clk(clk),
        .rstn(rstn),
        .done(done),
        .Psum(Psum),
        .Psum_buff_ren(Psum_buff_ren),
        .stall(stall),
        .OutputPsum(OutputPsum),
        .Psum_buff_valid(Psum_buff_valid)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rstn = 0;
        done = 0;
        Psum = 0;
        Psum_buff_ren = 0;

        #10 rstn = 1;

        #10 done = 1;
        Psum = 8'hAA;
        #10
        Psum = 8'hBB;

        #10
        Psum = 8'hCC;

        #10
        Psum = 8'hDD;

        #10
        Psum = 8'hEE;

        #10
        Psum = 8'hFF;

        #10 done = 0;
        Psum_buff_ren = 1;

        #50 $stop;
    end
endmodule

