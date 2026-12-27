
module mac_unit (
    input wire clk,
    input wire reset,
    input wire enable,

    input wire signed [7:0] a,
    input wire signed [7:0] b,

    output reg signed [23:0] acc
);

    wire signed [15:0] product;

    // Multiply two 8-bit signed inputs
    assign product = a * b;

    // Accumulate the multiplication result
    always @(posedge clk) begin
        if (reset) begin
            acc <= 24'sd0;
        end
        else if (enable) begin
            acc <= acc + {{8{product[15]}}, product};
        end
    end

endmodule
