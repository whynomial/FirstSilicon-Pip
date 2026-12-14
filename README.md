# Pip · My first real chip

[![Circuit tests](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/test.yaml/badge.svg)](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/test.yaml)
[![Layout and precheck](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/gds.yaml/badge.svg)](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/gds.yaml)
[![Project documentation](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/docs.yaml/badge.svg)](https://github.com/whynomial/FirstSilicon-Pip/actions/workflows/docs.yaml)

Whynomial's Pip adds two bits. Build it in the [guided project](https://whynomial.github.io/my-first-chip.html) and try all four switch combinations. A correct design uses XOR for the ones bit and AND for the twos bit. [The pin card](docs/info.md) gives the answer key.

## What is here

This directory is the source project for one digital SKY130A tile. The top module is `tt_um_whynomial_pip`. It is combinational. The clock and reset stay in the interface for compatibility. Neither changes the sum.

| Student’s design | Board signal | Meaning |
| --- | --- | --- |
| a | ui_in[0] | First switch |
| b | ui_in[1] | Second switch |
| total[0] | uo_out[0] | Ones |
| total[1] | uo_out[1] | Twos |

The project holds the remaining output bits at zero and disables all bidirectional output drivers. The game exports a small logical module called `fs_pip`. The project implements the same equations with the shuttle interface. Never substitute the bare game file for `src/project.v`.

## Run the circuit test

Use Icarus Verilog, make and an active Python virtual environment. From this folder run

```sh
python -m pip install -r test/requirements.txt
cd test
make
python -m cocotb_tools.check_results results.xml
```

The test applies all 256 dedicated input bytes with eight combinations of clock, reset and enable, and varies the ignored bidirectional inputs. Each case checks the whole output byte, the bidirectional output values and the driver enables.

For the gate test, place the powered netlist from a matching build at `test/gate_level_netlist.v`, point `PDK_ROOT` to the parent of sky130A and run `make GATES=yes` in the test folder. Check results.xml again.

## From the browser to the layout

The [guided project](https://whynomial.github.io/my-first-chip.html) shows how to build Pip and trace its two gate outputs. [View the local layout](https://whynomial.github.io/pip-layout.png) or open the [GitHub Actions runs](https://github.com/whynomial/FirstSilicon-Pip/actions) to inspect the hardware checks. The GDS workflow builds the layout, runs Tiny Tapeout prechecks and simulates the gate netlist. A successful build does not reserve a tile or place a fabrication order.

The project uses the [Tiny Tapeout SKY130 Verilog template](https://github.com/TinyTapeout/ttsky-verilog-template) and targets the ttsky27a tools. Check the chosen run’s requirements before submission. Pip is available under the [Apache License 2.0](LICENSE). See [NOTICE](NOTICE) for attribution.
