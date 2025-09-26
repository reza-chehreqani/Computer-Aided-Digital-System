module TB;
    parameter IFMap_WIDTH = 16;
    parameter FILTER_WIDTH = 16;
    parameter IFMap_DEPTH = 12;
    parameter FILTER_DEPTH = 16;
    parameter IFMap_ADDR_WIDTH = 4;
    parameter FILTER_ADDR_WIDTH = 4;
    parameter PAR_IN_IF = 1;
    parameter PAR_IN_Filter = 1;
    parameter PAR_OUT = 1;

    reg clk;
    reg rstn;
    reg start;
    reg IF_buff_clr;
    reg IF_buff_wen;
    reg filter_buff_clr;
    reg filter_buff_wen;
    reg Psum_buff_ren;
    reg [IFMap_ADDR_WIDTH - 1 : 0] stride;
    reg [FILTER_ADDR_WIDTH - 1 : 0] filter_size;
    reg [PAR_IN_IF * (IFMap_WIDTH + 2) - 1 : 0] IFMap;
    reg [PAR_IN_Filter * FILTER_WIDTH - 1 : 0] Filter;

    wire IF_buff_ready;
    wire filter_buff_ready;
    wire [PAR_OUT * IFMap_WIDTH - 1 : 0] OutputPsum;
    wire Psum_buff_valid;

    Conv #(
        .IFMap_WIDTH(IFMap_WIDTH),
        .FILTER_WIDTH(FILTER_WIDTH),
        .IFMap_DEPTH(IFMap_DEPTH),
        .FILTER_DEPTH(FILTER_DEPTH),
        .IFMap_ADDR_WIDTH(IFMap_ADDR_WIDTH),
        .FILTER_ADDR_WIDTH(FILTER_ADDR_WIDTH),
        .PAR_IN_IF(PAR_IN_IF),
        .PAR_IN_Filter(PAR_IN_Filter),
        .PAR_OUT(PAR_OUT)
    ) dut (
        .clk(clk),
        .rstn(rstn),
        .start(start),
        .IF_buff_clr(IF_buff_clr),
        .IF_buff_wen(IF_buff_wen),
        .filter_buff_clr(filter_buff_clr),
        .filter_buff_wen(filter_buff_wen),
        .Psum_buff_ren(Psum_buff_ren),
        .stride(stride),
        .filter_size(filter_size),
        .IFMap(IFMap),
        .Filter(Filter),
        .IF_buff_ready(IF_buff_ready),
        .filter_buff_ready(filter_buff_ready),
        .OutputPsum(OutputPsum),
        .Psum_buff_valid(Psum_buff_valid)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rstn = 0;
        start = 0;
        IF_buff_clr = 0;
        IF_buff_wen = 0;
        filter_buff_clr = 0;
        filter_buff_wen = 0;
        Psum_buff_ren = 0;
        stride = 4;
        filter_size = 4;
        IFMap = 0;
        Filter = 0;

        #10 rstn = 1;
        start = 1;
        Psum_buff_ren = 1;

        #10 start = 0;
        IF_buff_clr = 1;
        filter_buff_clr = 1;
        #10 IF_buff_clr = 0;
        filter_buff_clr = 0;
        IF_buff_wen = 1;
        filter_buff_wen = 1;
        IFMap = 18'b101111111111011111;
        Filter = 16'b1111111111001001;

        # 10
        IFMap = 18'b000000000000100000;
        Filter = 16'b0000000000001001;

        # 10 IF_buff_wen = 0;
        Filter = 16'b1111111111100100;

        # 10 IF_buff_wen = 1;
        IFMap = 18'b001111111111100111;
        Filter = 16'b0000000000110110;

        # 10
        IFMap = 18'b001111111111011000;
        Filter = 16'b0000000000011110;

        # 10 filter_buff_wen = 0;
        IFMap = 18'b001111111111101001;

        # 10 filter_buff_wen = 1;
        IFMap = 18'b000000000000111110;
        Filter = 16'b1111111111011000;

        # 10
        IFMap = 18'b001111111111100000;
        Filter = 16'b0000000000110100;

        # 10 filter_buff_wen = 0;
        IFMap = 18'b010000000000100011;

        # 10 filter_buff_wen = 1;
        IFMap = 18'b100000000000000101;
        Filter = 16'b0000000000111111;

        # 10 IF_buff_wen = 0;
        Filter = 16'b1111111111000100;

        # 10 IF_buff_wen = 1;
        IFMap = 18'b001111111111101110;
        Filter = 16'b0000000000101110;

        # 10
        IFMap = 18'b000000000000100000;
        Filter = 16'b0000000000011111;

        # 10
        IFMap = 18'b001111111111010000;
        Filter = 16'b0000000000101111;

        # 10
        IFMap = 18'b001111111111001100;
        Filter = 16'b0000000000100100;

        # 10
        IFMap = 18'b001111111111001111;
        Filter = 16'b1111111111101101;

        # 10
        IFMap = 18'b001111111111101111;
        Filter = 16'b1111111111001110;

        # 10
        IFMap = 18'b011111111111001111;
        Filter = 16'b1111111111011011;

        # 10 IF_buff_wen = 0;
        filter_buff_wen = 0;

        #1000 $stop;
    end
endmodule
