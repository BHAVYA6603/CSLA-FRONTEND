# 16-bit Carry Select Adder (CSLA)

## Overview

This repository includes Verilog RTL for a 16-bit Carry Select Adder (CSLA),
built from Ripple Carry Adder (RCA) and carry-select blocks. The top-level
adder registers its sum and carry outputs.

This repository contains RTL and simulation sources only. It does not include
transistor-level schematics, custom physical layout, or GDSII files.

## Design Flow & Tools

- **RTL architecture:** HNG full-adder cells and COG multiplexers form the
  RCA and carry-select blocks.
- **Simulation:** A self-checking testbench exercises representative operands,
  carry-in values, and overflow.
- **Physical design:** Not included in this repository; see the external
  architecture and design-flow reference below.

## Key Highlights

- A 16-bit datapath partitioned into 2-, 2-, 3-, 4-, and 5-bit blocks.
- Asynchronous active-high reset and rising-edge registered outputs.
- Separate 128-bit permutation, Gray-code, bit-plane, and constant-XOR RTL
  examples are also included; they are not part of the CSLA datapath.

## Files

- [CSLA RTL](rtl/csla_existing_16bit.v): HNG/COG cells, RCA/CSLA blocks, and
  the 16-bit registered adder.
- [CSLA testbench](sim/tb_csla_existing_16bit.v): self-checking test vectors.
- [128-bit transformation RTL](rtl/combination_modules.v)
- [Transformation simulation demo](sim/top_combined_module.v)
- [External CSLA.v reference](https://github.com/dileep-reddy-bontha/cmos-16bit-carry-select-adder/blob/main/CSLA.v)
- [External architecture and design-flow reference](https://github.com/dileep-reddy-bontha/cmos-16bit-carry-select-adder/blob/main/docs/architecture-and-flow.md)

## Simulation

With Icarus Verilog installed, run these commands from the repository root:

```sh
iverilog -g2012 -s tb_csla_existing_16bit -o csla.vvp rtl/csla_existing_16bit.v sim/tb_csla_existing_16bit.v
vvp csla.vvp

iverilog -g2012 -s top_combined_module -o demo.vvp rtl/combination_modules.v sim/top_combined_module.v
vvp demo.vvp
```

The CSLA testbench checks each result against 17-bit arithmetic. The
transformation demo displays the five outputs after 10 ns and finishes after
another 10 ns.
