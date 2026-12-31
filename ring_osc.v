// ring_osc.v
// One Ring Oscillator for RO-PUF
// 5 inverting stages: 1 NAND (enable) + 4 NOT gates

module ring_osc (
    input  wire enable,
    output wire ro_out
);

    wire n1, n2, n3, n4;

    // NAND gate - enable control, acts as the 1st inverter
    // enable = 0 -> n1 = 1, loop broken, oscillator stopped
    // enable = 1 -> n1 = ~ro_out, behaves like a NOT gate, oscillator runs
    assign n1 = ~(enable & ro_out) /* synthesis keep */;

    // 4 NOT gates
    assign n2 = ~n1 /* synthesis keep */;
    assign n3 = ~n2 /* synthesis keep */;
    assign n4 = ~n3 /* synthesis keep */;
    assign ro_out = ~n4 /* synthesis keep */;

endmodule
