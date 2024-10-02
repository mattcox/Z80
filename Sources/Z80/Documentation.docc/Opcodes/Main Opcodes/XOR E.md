# XOR E

XOR `E` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `E` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `E` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AB | XOR E | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |