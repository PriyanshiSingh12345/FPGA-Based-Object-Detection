
`timescale 1ns / 1ps

module image_input (
    input  wire img_select, // 0 = No Object, 1 = Object Present

    output reg signed [7:0] p0,  p1,  p2,  p3,
    output reg signed [7:0] p4,  p5,  p6,  p7,
    output reg signed [7:0] p8,  p9,  p10, p11,
    output reg signed [7:0] p12, p13, p14, p15,

    output wire signed [7:0] w0, w1, w2,
    output wire signed [7:0] w3, w4, w5,
    output wire signed [7:0] w6, w7, w8
);

    // Real Sobel Edge Detection Kernel (Horizontal)
    assign w0 = -8'sd1; assign w1 = 8'sd0; assign w2 = 8'sd1;
    assign w3 = -8'sd2; assign w4 = 8'sd0; assign w5 = 8'sd2;
    assign w6 = -8'sd1; assign w7 = 8'sd0; assign w8 = 8'sd1;

    always @(*) begin
        if (img_select == 1'b0) begin
            // Case 0: Plain Background (No Object)
            p0=10;  p1=10;  p2=10;  p3=10;
            p4=10;  p5=10;  p6=10;  p7=10;
            p8=10;  p9=10;  p10=10; p11=10;
            p12=10; p13=10; p14=10; p15=10;
        end else begin
            // Case 1: Bright Object (100) on Dark Background (10)
            p0=10;  p1=10;  p2=100; p3=100;
            p4=10;  p5=10;  p6=100; p7=100;
            p8=10;  p9=10;  p10=100; p11=100;
            p12=10; p13=10; p14=100; p15=100;
        end
    end

endmodule