# SRL (IX+d),H

Shift value at `IX` plus offset right, store in the `H` register, set MSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IX` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The memory location pointed to by the `IX` register plus the signed offset is updated with the result of the shift right operation, and the result is written to the `H` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3C | SRL (IX+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |