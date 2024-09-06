# RRC (IX+d),B

Rotate memory at `IX` + offset right through carry and store in `B`.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset right through the carry flag, and store in register `B`.

The least significant bit of the byte is copied to the carry flag and shifted into the most significant bit position.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 08 | RRC (IX+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |