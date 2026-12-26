# CSLA Frontend RTL

This repository contains 128-bit combinational transformation modules, a
separate 16-bit registered carry-select adder, and simulation testbenches.

## 128-bit transformation modules

`rtl/combination_modules.v` contains:

- `permute_matrix`: reorders the 16 input bytes according to the requested
  byte-index mapping. Byte `i` is `in_matrix[i*8 +: 8]`; output bytes 0 through
  15 select input bytes `[3, 7, 11, 15, 14, 10, 6, 2, 1, 5, 9, 13, 12, 8, 4, 0]`.
- `binary_to_gray_128` and `btg`: equivalent binary-to-Gray converters using
  `binary_in ^ (binary_in >> 1)`.
- `bitplanes_128bit`: transposes 16 low-byte-first input bytes into eight
  16-bit planes. For each bit position `b`, `bitplanes_flat[b*16 +: 16]`
  contains that bit from input bytes 0 through 15, with byte 0 in the least
  significant position.
- `xor_gray_random`: XORs the two fixed 128-bit constants in the source.

`top_combined_module` in `sim/top_combined_module.v` is a no-port simulation
demo, not a synthesizable top. It assigns the example inputs, displays all five
outputs after 10 ns, and finishes after another 10 ns.

## 16-bit carry-select adder

`rtl/csla_existing_16bit.v` contains the separately supplied `HNG` full-adder
and `COG` multiplexer modules, 2- through 5-bit RCA/CSLA blocks, and the
registered `csla_existing_16bit` module. Its sum is captured on the rising
clock edge; reset is asynchronous and active high. The 16-bit datapath uses a
2/2/3/4/5-bit partition.

The attached project-context document describes a proposed hybrid
quantum-reversible CSLA using RCA/RBEC blocks. This implementation is separate
from that proposal: the supplied RTL contains HNG/COG-based RCA and carry-select
blocks, and does not define an RBEC module. It should not be treated as a
verification or realization of the document's proposed architecture.

## Simulation

With Icarus Verilog installed, run from the repository root:

```sh
iverilog -g2012 -s top_combined_module -o demo.vvp rtl/combination_modules.v sim/top_combined_module.v
vvp demo.vvp

iverilog -g2012 -s tb_csla_existing_16bit -o csla.vvp rtl/csla_existing_16bit.v sim/tb_csla_existing_16bit.v
vvp csla.vvp
```

The first command pair prints the transformation demo outputs. The second
checks the 16-bit adder against arithmetic results for carry, overflow, and
representative input patterns.

## Layout

```text
rtl/
  combination_modules.v
  csla_existing_16bit.v
sim/
  top_combined_module.v
  tb_csla_existing_16bit.v
```
