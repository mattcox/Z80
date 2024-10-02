# SRA (IX+d)

Shift value at `IX` plus offset right, retain MSB.

## Overview

Shifts the value at the memory location pointed to by the `IX` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit remains unchanged.

The memory location pointed to by the `IX` register plus the signed offset is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2E | SRA (IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |