# XOR A

XOR `A` with itself, result is zero.

## Overview

Performs a bitwise XOR operation between register `A` and itself, resulting in zero and storing the result in `A`.

Each bit of the result is set to 0 since each bit of `A` is XORed with itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AF | XOR A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |