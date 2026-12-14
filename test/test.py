"""Run the identical pin checks on the source and routed netlist."""
import cocotb
from cocotb.triggers import Timer


@cocotb.test()
async def pip_pins(dut):
    for controls in range(8):
        dut.clk.value = controls & 1
        dut.rst_n.value = (controls >> 1) & 1
        dut.ena.value = (controls >> 2) & 1
        for data in range(256):
            dut.ui_in.value = data
            dut.uio_in.value = (data * 17 + controls) & 255
            await Timer(100, unit="ns")
            expected = (data & 1) + ((data >> 1) & 1)
            assert int(dut.uo_out.value) == expected, (data, controls)
            assert int(dut.uio_out.value) == 0
            assert int(dut.uio_oe.value) == 0
