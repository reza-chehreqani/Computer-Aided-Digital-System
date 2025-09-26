module DataProcessing #(
    parameter IFMap_WIDTH, FILTER_WIDTH
) (
    input clk, rstn,
    input valid, done,
    input stall,
    input [IFMap_WIDTH - 1 : 0] InputFeature,
    input [FILTER_WIDTH - 1 : 0] Filter,
    output done_Psum,
    output [IFMap_WIDTH - 1 : 0] PsumReg
);
    wire done_reg, valid_reg;
    wire [IFMap_WIDTH - 1 : 0] InputFeatureReg;

    register #(
        .DATA_WIDTH(IFMap_WIDTH + 2)
    ) input_feature_reg (
        .clk(clk), .rstn(rstn),
        .en(~stall),
        .d({done, valid, InputFeature}),
        .q({done_reg, valid_reg, InputFeatureReg})
    );

    wire [IFMap_WIDTH - 1 : 0] MultOut;
    assign MultOut = InputFeatureReg * Filter;

    wire done_mult, valid_mult;
    wire [IFMap_WIDTH - 1 : 0] MultOutReg;

    register #(
        .DATA_WIDTH(IFMap_WIDTH + 2)
    ) mult_reg (
        .clk(clk), .rstn(rstn),
        .en(~stall),
        .d({done_reg, valid_reg, MultOut}),
        .q({done_mult, valid_mult, MultOutReg})
    );

    wire [IFMap_WIDTH - 1 : 0] Psum;
    assign Psum = (~stall & done_Psum) ? MultOutReg : MultOutReg + PsumReg;

    register #(
        .DATA_WIDTH(IFMap_WIDTH)
    ) Psum_reg (
        .clk(clk), .rstn(rstn),
        .en(~stall & valid_mult),
        .d(Psum),
        .q(PsumReg)
    );
    dff done_Psum_reg (
        .clk(clk),
        .rstn(rstn),
        .en(~stall),
        .d(done_mult),
        .q(done_Psum)
    );
endmodule