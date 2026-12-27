`timescale 1ns / 1ps

module tb_final;

    reg clk;
    reg reset;
    reg enable;
    reg img_select;

    wire signed [23:0] result;
    wire done;
    wire object_detected;

    object_detection_top uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .img_select(img_select),
        .result(result),
        .done(done),
        .object_detected(object_detected)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        // --- TEST 1: NO OBJECT (Plain Background) ---
        img_select = 0;
        reset = 1;
        enable = 0;
        #20;
        reset = 0;
        enable = 1;
        wait(done == 1);
        #10;
        $display("TEST 1 (No Object)      -> RESULT = %0d, DETECTED = %b", result, object_detected);

        // --- TEST 2: OBJECT PRESENT ---
        img_select = 1;
        reset = 1;
        enable = 0;
        #20;
        reset = 0;
        enable = 1;
        wait(done == 1);
        #10;
        $display("TEST 2 (Object Present) -> RESULT = %0d, DETECTED = %b", result, object_detected);

        $finish;
    end

endmodule