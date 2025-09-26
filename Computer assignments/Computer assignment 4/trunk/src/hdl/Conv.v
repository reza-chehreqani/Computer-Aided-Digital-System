module Conv #(
    parameter IFMap_WIDTH, FILTER_WIDTH,
    parameter IFMap_DEPTH, FILTER_DEPTH,
    parameter IFMap_ADDR_WIDTH, FILTER_ADDR_WIDTH,
    parameter PAR_IN_IF, PAR_IN_Filter,
    parameter PAR_OUT
) (
    input clk, rstn,
    input start,
    input IF_buff_clr, IF_buff_wen,
    input filter_buff_clr, filter_buff_wen,
    input Psum_buff_ren,
    input [IFMap_ADDR_WIDTH - 1 : 0] stride,
    input [FILTER_ADDR_WIDTH - 1 : 0] filter_size,
    input [PAR_IN_IF * (IFMap_WIDTH + 2) - 1 : 0] IFMap,
    input [PAR_IN_Filter * FILTER_WIDTH - 1 : 0] Filter,
    output IF_buff_ready, filter_buff_ready,
    output [PAR_OUT * IFMap_WIDTH - 1 : 0] OutputPsum,
    output Psum_buff_valid
);

    wire stall, valid, done, done_Psum;
    wire [IFMap_WIDTH - 1 : 0] ReadDataIF, PsumReg;
    wire [FILTER_WIDTH - 1 : 0] ReadDataFilter;

    DataLoader #(
        .IFMap_WIDTH(IFMap_WIDTH), .FILTER_WIDTH(FILTER_WIDTH),
        .IFMap_DEPTH(IFMap_DEPTH), .FILTER_DEPTH(FILTER_DEPTH),
        .IFMap_ADDR_WIDTH(IFMap_ADDR_WIDTH), .FILTER_ADDR_WIDTH(FILTER_ADDR_WIDTH),
        .PAR_IN_IF(PAR_IN_IF), .PAR_IN_Filter(PAR_IN_Filter)
    ) data_loader (
        .clk(clk), .rstn(rstn),
        .start(start), .stall(stall),
        .IF_buff_clr(IF_buff_clr), .IF_buff_wen(IF_buff_wen),
        .filter_buff_clr(filter_buff_clr), .filter_buff_wen(filter_buff_wen),
        .stride(stride),
        .filter_size(filter_size),
        .IFMap(IFMap),
        .Filter(Filter),
        .IF_buff_ready(IF_buff_ready), .filter_buff_ready(filter_buff_ready),
        .ReadDataIF(ReadDataIF),
        .ReadDataFilter(ReadDataFilter),
        .valid(valid), .done(done)
    );

    DataProcessing #(
        .IFMap_WIDTH(IFMap_WIDTH), .FILTER_WIDTH(FILTER_WIDTH)
    ) data_processing (
        .clk(clk), .rstn(rstn),
        .valid(valid), .done(done),
        .stall(stall),
        .InputFeature(ReadDataIF),
        .Filter(ReadDataFilter),
        .done_Psum(done_Psum),
        .PsumReg(PsumReg)
    );

    DataStorer #(
        .IFMap_WIDTH(IFMap_WIDTH),
        .IFMap_ADDR_WIDTH(IFMap_ADDR_WIDTH), .FILTER_ADDR_WIDTH(FILTER_ADDR_WIDTH),
        .PAR_OUT(PAR_OUT)
    ) data_storer (
        .clk(clk), .rstn(rstn),
        .done(done_Psum),
        .Psum(PsumReg),
        .Psum_buff_ren(Psum_buff_ren),
        .stall(stall),
        .OutputPsum(OutputPsum),
        .Psum_buff_valid(Psum_buff_valid)
    );
endmodule