module detector #(
    parameter signed [23:0] THRESHOLD = 24'sd30
)(
    input  wire signed [23:0] feature_in,
    output wire               object_detected
);

    // Agar feature value threshold se zyada hai toh object detect hoga
    assign object_detected = (feature_in > THRESHOLD) ? 1'b1 : 1'b0;

endmodule