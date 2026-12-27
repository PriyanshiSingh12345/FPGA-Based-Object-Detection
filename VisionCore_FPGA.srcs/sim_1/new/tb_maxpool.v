module tb_maxpool;

reg signed [23:0] pixel0, pixel1, pixel2, pixel3;
wire signed [23:0] max_out;

maxpool2x2 uut (
    .pixel0(pixel0),
    .pixel1(pixel1),
    .pixel2(pixel2),
    .pixel3(pixel3),
    .max_out(max_out)
);

initial begin

    pixel0 = 12;
    pixel1 = 25;
    pixel2 = 8;
    pixel3 = 19;
    #10;
    $display("Maximum = %d", max_out);

    pixel0 = 5;
    pixel1 = 15;
    pixel2 = 30;
    pixel3 = 10;
    #10;
    $display("Maximum = %d", max_out);

    pixel0 = -5;
    pixel1 = -2;
    pixel2 = -10;
    pixel3 = -7;
    #10;
    $display("Maximum = %d", max_out);

    $finish;
end

endmodule