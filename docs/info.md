## How it works

Pip adds two one-bit numbers. The ones light turns on when exactly one input is high. The twos light turns on when both are high. Read the two digits in the order carry, sum. The circuit is combinational and needs no clock.

## How to test

Select the project. Toggle input 0 for A and input 1 for B. The low two output bits show the total in binary. The other dedicated outputs stay low. The bidirectional pins are inputs and are ignored.

| A | B | Output 1 | Output 0 | Total |
|---|---|----------|----------|-------|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 1 | 1 | 1 | 0 | 2 |

Try changing the unused inputs. Do the two result lights change?

## External hardware

None beyond the demo board.
