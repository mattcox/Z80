# RRC (IY+d),L

Rotate memory at `IY` + offset right through carry and store in `L`.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset right through the carry flag, and store in register `L`.

The least significant bit of the byte is copied to the carry flag and shifted into the most significant bit position.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0D | RRC (IY+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |