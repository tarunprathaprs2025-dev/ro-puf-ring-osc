# RO-PUF - Ring Oscillator

Team 1: `ring_osc.v`

One ring oscillator for an RO-PUF (Ring Oscillator Physical Unclonable Function).

## Design

- 5 inverting stages in total: 1 NAND gate + 4 NOT gates
- The NAND gate is the enable control and also acts as the first inverter
- An odd number of inverters is required for oscillation

| enable | NAND output | Result |
| --- | --- | --- |
| 0 | Always 1 | Loop broken, oscillator stopped |
| 1 | NOT of feedback | Behaves like a NOT gate, oscillator runs |

Both oscillators must start and stop at exactly the same time so the counter comparison is fair, which is why a plain loop of 5 NOT gates is not used: it cannot be stopped.

## Notes

- `/* synthesis keep */` is used so Quartus does not optimise away the gates.
- The oscillator needs real gate delay, so it oscillates on FPGA hardware, not in zero-delay simulation.

## File

- `ring_osc.v` - single ring oscillator module
