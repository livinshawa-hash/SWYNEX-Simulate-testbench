// Output is 1 only when not in reset, enabled, and both inputs are 1.
module digital_controller (
    input  wire reset,      // active-high
    input  wire enable,     // active-high
    input  wire input_a,
    input  wire input_b,
    output wire out
);
    assign out = ~reset & enable & input_a & input_b;
endmodule
