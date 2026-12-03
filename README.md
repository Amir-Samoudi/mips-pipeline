# Pipelined MIPS Processor

A 32-bit, five-stage MIPS processor in Verilog, developed for the Computer architecture course. Includes forwarding, hazard detection, separate instruction and data memories, and sorting examples.

## Files

- `rtl/` — processor modules and pipeline registers.
- `sim/` — testbench, binary memory images, and a ModelSim waveform setup.
- `programs/bubble_sort/` — MIPS assembly, a C reference, and memory images.
- `programs/merge_sort/` — MIPS assembly example.

## Simulation

With ModelSim or Questa installed, run from the repository root:

```sh
cd sim
vlib work
vlog ../rtl/*.v TB_MIPS_Pipeline.v
vsim -c work.TB_MIPS_Pipeline -do "run -all; quit -f"
```

Run from `sim/` so the processor can load `inst_mem.txt` and `data_mem.txt`. inspect data memory to check the result.

For waveforms, start `vsim -voptargs=+acc work.TB_MIPS_Pipeline`, then enter `do wave.do` and `run -all` in the simulator console.

The assembly examples are provided as source references. To run a different program on the RTL, assemble it for the processor's supported instructions and memory map, then replace the binary memory images in `sim/`.
