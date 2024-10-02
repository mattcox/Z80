# SRL C

Shift `C` right, set MSB to 0.

## Overview

Shifts the value in register `C` right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The value in register `C` is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 39 | SRL C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |