# XOR H

XOR `H` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `H` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `H` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AC | XOR H | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |