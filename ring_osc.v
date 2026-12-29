// ring_osc.v
// One Ring Oscillator for RO-PUF
// 1 AND (enable) + 5 NOT gates = 5 inverting stages

module ring_osc (
    input  wire enable,
    output wire ro_out
);

    wire n0, n1, n2, n3, n4;

    // AND gate - enable control
    // enable = 0 -> n0 = 0, oscillation stop
    // enable = 1 -> n0 = ro_out, oscillation start
    assign n0 = enable & ro_out /* synthesis keep */;

    // 5 NOT gates
    assign n1 = ~n0 /* synthesis keep */;
    assign n2 = ~n1 /* synthesis keep */;
    assign n3 = ~n2 /* synthesis keep */;
    assign n4 = ~n3 /* synthesis keep */;
    assign ro_out = ~n4 /* synthesis keep */;

endmodule
