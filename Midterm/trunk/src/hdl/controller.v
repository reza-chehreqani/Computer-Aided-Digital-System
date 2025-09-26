module controller (
    input clk, in_reset, in_start,
    output reg out_reset, out_reset_N, out_read_N
);
    parameter Idle = 2'b00,  ReadN = 2'b01, Opt = 2'b10;

    reg [1:0] ps, ns;
    always @(ps, in_start) begin
        case (ps)
            Idle: ns = in_start ? ReadN : Idle;
            ReadN: ns = Opt;
            Opt: ns = Opt;
            default: ns = 2'bxx;
        endcase
    end

    always @(ps, in_start) begin
        {out_reset, out_reset_N, out_read_N} = 3'b0;
        case (ps)
            Idle: {out_reset, out_reset_N} = 2'b11;
            ReadN: {out_reset, out_read_N} = 2'b11;
            Opt: ;
            default: {out_reset, out_reset_N, out_read_N} = 3'bxxx;
        endcase
    end

    always @(posedge clk) begin
        if (in_reset)
            ps <= 2'b0;
        else
            ps <= ns;
    end
endmodule