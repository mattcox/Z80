# SLL C

Shift `C` left, set LSB to 0.

## Overview

Shifts the value in register `C` left by one bit. The least significant bit is set to 0, and the most significant bit is copied into the carry flag.

The value in register `C` is updated with the result of the shift left operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 31 | SLL C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |