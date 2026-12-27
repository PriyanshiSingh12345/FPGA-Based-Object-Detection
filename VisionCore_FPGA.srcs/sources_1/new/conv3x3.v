`timescale 1ns / 1ps

module conv3x3 (
    input wire clk,
    input wire reset,
    input wire enable,

    input wire signed [7:0] pixel0,
    input wire signed [7:0] pixel1,
    input wire signed [7:0] pixel2,
    input wire signed [7:0] pixel3,
    input wire signed [7:0] pixel4,
    input wire signed [7:0] pixel5,
    input wire signed [7:0] pixel6,
    input wire signed [7:0] pixel7,
    input wire signed [7:0] pixel8,

    input wire signed [7:0] weight0,
    input wire signed [7:0] weight1,
    input wire signed [7:0] weight2,
    input wire signed [7:0] weight3,
    input wire signed [7:0] weight4,
    input wire signed [7:0] weight5,
    input wire signed [7:0] weight6,
    input wire signed [7:0] weight7,
    input wire signed [7:0] weight8,

    output reg signed [23:0] result,
    output reg done
);

    // 9 Parallel Multipliers (INT8 x INT8 = 16-bit signed)
    wire signed [15:0] p0 = pixel0 * weight0;
    wire signed [15:0] p1 = pixel1 * weight1;
    wire signed [15:0] p2 = pixel2 * weight2;
    wire signed [15:0] p3 = pixel3 * weight3;
    wire signed [15:0] p4 = pixel4 * weight4;
    wire signed [15:0] p5 = pixel5 * weight5;
    wire signed [15:0] p6 = pixel6 * weight6;
    wire signed [15:0] p7 = pixel7 * weight7;
    wire signed [15:0] p8 = pixel8 * weight8;

    // Parallel Adder Tree (Sign-extended to 24-bit)
    wire signed [23:0] parallel_sum;
    assign parallel_sum = {{8{p0[15]}}, p0} + {{8{p1[15]}}, p1} + {{8{p2[15]}}, p2} +
                          {{8{p3[15]}}, p3} + {{8{p4[15]}}, p4} + {{8{p5[15]}}, p5} +
                          {{8{p6[15]}}, p6} + {{8{p7[15]}}, p7} + {{8{p8[15]}}, p8};

    // Single-cycle output registration
    always @(posedge clk) begin
        if (reset) begin
            result <= 24'sd0;
            done   <= 1'b0;
        end
        else if (enable && !done) begin
            result <= parallel_sum;
            done   <= 1'b1;
        end
    end

endmodule