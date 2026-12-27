`timescale 1ns / 1ps

module object_detection_top (
    input wire clk,
    input wire reset,
    input wire enable,
    input wire img_select,

    output wire signed [23:0] result,
    output wire done,
    output wire object_detected
);

    // 4x4 Image wires
    wire signed [7:0] p0, p1, p2, p3;
    wire signed [7:0] p4, p5, p6, p7;
    wire signed [7:0] p8, p9, p10, p11;
    wire signed [7:0] p12, p13, p14, p15;

    // 3x3 Weight wires
    wire signed [7:0] w0, w1, w2, w3, w4, w5, w6, w7, w8;

    // Intermediate pipeline wires
    wire signed [23:0] c0, c1, c2, c3;
    wire signed [23:0] r0, r1, r2, r3;
    wire signed [23:0] pool_out;
    wire d0, d1, d2, d3;

    // 1. Image & Weights Source
    image_input img (
        .img_select(img_select),
        .p0(p0),   .p1(p1),   .p2(p2),   .p3(p3),
        .p4(p4),   .p5(p5),   .p6(p6),   .p7(p7),
        .p8(p8),   .p9(p9),   .p10(p10), .p11(p11),
        .p12(p12), .p13(p13), .p14(p14), .p15(p15),
        .w0(w0), .w1(w1), .w2(w2),
        .w3(w3), .w4(w4), .w5(w5),
        .w6(w6), .w7(w7), .w8(w8)
    );

    // 2. Four Parallel 3x3 Convolution Windows
    conv3x3 conv0 (
        .clk(clk), .reset(reset), .enable(enable),
        .pixel0(p0), .pixel1(p1), .pixel2(p2),
        .pixel3(p4), .pixel4(p5), .pixel5(p6),
        .pixel6(p8), .pixel7(p9), .pixel8(p10),
        .weight0(w0), .weight1(w1), .weight2(w2),
        .weight3(w3), .weight4(w4), .weight5(w5),
        .weight6(w6), .weight7(w7), .weight8(w8),
        .result(c0), .done(d0)
    );

    conv3x3 conv1 (
        .clk(clk), .reset(reset), .enable(enable),
        .pixel0(p1), .pixel1(p2),  .pixel2(p3),
        .pixel3(p5), .pixel4(p6),  .pixel5(p7),
        .pixel6(p9), .pixel7(p10), .pixel8(p11),
        .weight0(w0), .weight1(w1), .weight2(w2),
        .weight3(w3), .weight4(w4), .weight5(w5),
        .weight6(w6), .weight7(w7), .weight8(w8),
        .result(c1), .done(d1)
    );

    conv3x3 conv2 (
        .clk(clk), .reset(reset), .enable(enable),
        .pixel0(p4),  .pixel1(p5),  .pixel2(p6),
        .pixel3(p8),  .pixel4(p9),  .pixel5(p10),
        .pixel6(p12), .pixel7(p13), .pixel8(p14),
        .weight0(w0), .weight1(w1), .weight2(w2),
        .weight3(w3), .weight4(w4), .weight5(w5),
        .weight6(w6), .weight7(w7), .weight8(w8),
        .result(c2), .done(d2)
    );

    conv3x3 conv3 (
        .clk(clk), .reset(reset), .enable(enable),
        .pixel0(p5),  .pixel1(p6),  .pixel2(p7),
        .pixel3(p9),  .pixel4(p10), .pixel5(p11),
        .pixel6(p13), .pixel7(p14), .pixel8(p15),
        .weight0(w0), .weight1(w1), .weight2(w2),
        .weight3(w3), .weight4(w4), .weight5(w5),
        .weight6(w6), .weight7(w7), .weight8(w8),
        .result(c3), .done(d3)
    );

    // 3. ReLU Activation Layer
    relu relu0 (.data_in(c0), .data_out(r0));
    relu relu1 (.data_in(c1), .data_out(r1));
    relu relu2 (.data_in(c2), .data_out(r2));
    relu relu3 (.data_in(c3), .data_out(r3));

    // 4. 2x2 Max Pooling Layer
    maxpool2x2 pool (
        .pixel0(r0),
        .pixel1(r1),
        .pixel2(r2),
        .pixel3(r3),
        .max_out(pool_out)
    );

    // 5. Object Detection Threshold Logic
    detector #(
        .THRESHOLD(24'sd30)
    ) det (
        .feature_in(pool_out),
        .object_detected(object_detected)
    );

    assign result = pool_out;
    assign done   = d0 & d1 & d2 & d3;

endmodule