# OR D

Bitwise OR `A` with `D`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the value in register `D`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B2 | OR D | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |