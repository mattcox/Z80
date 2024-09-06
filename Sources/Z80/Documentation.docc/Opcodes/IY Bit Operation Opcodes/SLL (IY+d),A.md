# SLL (IY+d),A

Shift value at `IY` plus offset left, store in the `A` register, set LSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset left by one bit. The least significant bit is set to 0, and the most significant bit is copied into the carry flag.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift left operation, and the result is written to the `A` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 37 | SLL (IY+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |