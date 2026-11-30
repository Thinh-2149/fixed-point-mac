module circuit (
    input wire clk, reset, clear, enable,
    input wire signed [7:0] a, b,
    output reg signed [23:0] accumulator,
    output reg signed [7:0] result,
    output reg saturated
);
    wire signed [15:0] product = a * b;
    wire signed [23:0] quantized =
        (accumulator + (accumulator < 0 ? 24'sd15 : 24'sd0)) >>> 4;

    always @(posedge clk)
        if (reset || clear) accumulator <= 0;
        else if (enable) accumulator <= accumulator + {{8{product[15]}}, product};

    always @* begin
        saturated = 1;
        if (quantized > 24'sd127) result = 127;
        else if (quantized < -24'sd128) result = -128;
        else begin
            result = quantized[7:0];
            saturated = 0;
        end
    end
endmodule
