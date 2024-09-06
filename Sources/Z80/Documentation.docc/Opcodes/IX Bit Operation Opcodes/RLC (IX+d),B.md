# RLC (IX+d),B

Rotate memory at `IX` + offset left through carry and store in `B`.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset left through the carry flag, and store in register `B`.

The most significant bit of the byte is copied to the carry flag and shifted into the least significant bit position.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 00 | RLC (IX+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |