module tb_relu;

reg signed [23:0] data_in;
wire signed [23:0] data_out;

relu uut (
    .data_in(data_in),
    .data_out(data_out)
);

initial begin

    data_in = -5;
    #10;
    $display("Input = %d, Output = %d", data_in, data_out);

    data_in = 7;
    #10;
    $display("Input = %d, Output = %d", data_in, data_out);

    data_in = 0;
    #10;
    $display("Input = %d, Output = %d", data_in, data_out);

    $finish;
end

endmodule