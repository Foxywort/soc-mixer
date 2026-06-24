# SOC Mixer

Public source release for a mixer, multiplier, and DDS experiment with UVM verification.

## Contents

- `rtl/`: standalone multiplier source.
- `uvm_mult_win/rtl/`: Verilog DUT files used by the UVM flow.
- `uvm_mult_win/tb/`: SystemVerilog/UVM testbench.
- `uvm_mult_win/run.do`: QuestaSim run script.
- `vivado/constraints/`: board constraint file.
- `vivado/ip/`: Xilinx DDS Compiler IP configuration files (`.xci`).

Generated Vivado runs, generated IP output, bitstreams, simulation outputs, coverage databases, waveforms, reports, and personal coursework files are intentionally omitted. Regenerate the DDS IP output in Vivado from the included `.xci` files when needed.

## Run

QuestaSim or ModelSim with SystemVerilog/UVM support is expected.

```tcl
cd uvm_mult_win
vsim -do run.do
```

## License

MIT License.
