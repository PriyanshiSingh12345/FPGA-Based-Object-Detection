
`timescale 1ns / 1ps

module tb_conv3x3;

    reg clk, reset, enable;

    reg signed [7:0] p0,p1,p2,p3,p4,p5,p6,p7,p8;
    reg signed [7:0] w0,w1,w2,w3,w4,w5,w6,w7,w8;

    wire signed [23:0] result;
    wire done;

    conv3x3 uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),

        .pixel0(p0), .pixel1(p1), .pixel2(p2),
        .pixel3(p3), .pixel4(p4), .pixel5(p5),
        .pixel6(p6), .pixel7(p7), .pixel8(p8),

        .weight0(w0), .weight1(w1), .weight2(w2),
        .weight3(w3), .weight4(w4), .weight5(w5),
        .weight6(w6), .weight7(w7), .weight8(w8),

        .result(result),
        .done(done)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        enable = 0;

        p0=1; p1=1; p2=1;
        p3=1; p4=1; p5=1;
        p6=1; p7=1; p8=1;

        w0=1; w1=2; w2=3;
        w3=4; w4=5; w5=6;
        w6=7; w7=8; w8=9;

        @(negedge clk);
        reset = 0;
        enable = 1;

        wait(done == 1);
        #1;

        $display("Convolution Result = %0d", result);

        if (result == 45)
            $display("SUCCESS: CONV3x3 WORKING!");
        else
            $display("ERROR: INCORRECT RESULT!");

        enable = 0;
        $finish;
    end

endmodule
