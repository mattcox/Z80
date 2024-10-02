# SRA A

Shift `A` right, retain MSB.

## Overview

Shifts the value in register `A` right by one bit. The least significant bit is copied into the carry flag, and the most significant bit remains unchanged.

The value in register `A` is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2F | SRA A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |