# RO-PUF - Ring Oscillator

Team 1: `ring_osc.v`

One ring oscillator for an RO-PUF (Ring Oscillator Physical Unclonable Function).

## Design

- 1 AND gate for enable control
- 5 NOT gates in a loop
- 5 inverting stages in total, so the loop oscillates when enabled

| enable | Behaviour |
| --- | --- |
| 0 | `n0 = 0`, oscillation stopped |
| 1 | `n0 = ro_out`, oscillation starts |

## Notes

- `/* synthesis keep */` is used so Quartus does not optimise away the NOT gates.
- The oscillator needs real gate delay, so it oscillates on FPGA hardware, not in zero-delay simulation.

## File

- `ring_osc.v` - single ring oscillator module
