
`timescale 1ns / 1ps

module tb_mac_unit;

    reg clk;
    reg reset;
    reg enable;

    reg signed [7:0] a;
    reg signed [7:0] b;

    wire signed [23:0] acc;

    // Instantiate MAC unit
    mac_unit uut (
        .clk(clk),
        .reset(reset),
        .enable(enable),
        .a(a),
        .b(b),
        .acc(acc)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Apply test inputs
    initial begin

        reset = 1;
        enable = 0;
        a = 0;
        b = 0;

        @(negedge clk);
        reset = 0;
        enable = 1;

        // Test 1: 2 x 3 = 6
        a = 8'sd2;
        b = 8'sd3;
        @(posedge clk);
        #1;
        $display("Test 1: ACC = %0d", acc);

        // Test 2: 4 x 5 = 20
        @(negedge clk);
        a = 8'sd4;
        b = 8'sd5;
        @(posedge clk);
        #1;
        $display("Test 2: ACC = %0d", acc);

        // Test 3: 3 x 2 = 6
        @(negedge clk);
        a = 8'sd3;
        b = 8'sd2;
        @(posedge clk);
        #1;
        $display("Test 3: ACC = %0d", acc);

        // Check final result
        if (acc == 24'sd32)
            $display("SUCCESS: MAC UNIT WORKING!");
        else
            $display("ERROR: INCORRECT RESULT!");

        $finish;
    end

endmodule
