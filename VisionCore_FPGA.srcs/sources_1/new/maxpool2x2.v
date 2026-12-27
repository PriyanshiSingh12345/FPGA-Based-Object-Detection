module maxpool2x2 (
    input signed [23:0] pixel0,
    input signed [23:0] pixel1,
    input signed [23:0] pixel2,
    input signed [23:0] pixel3,
    output reg signed [23:0] max_out
);

always @(*) begin
    max_out = pixel0;

    if (pixel1 > max_out)
        max_out = pixel1;

    if (pixel2 > max_out)
        max_out = pixel2;

    if (pixel3 > max_out)
        max_out = pixel3;
end

endmodule