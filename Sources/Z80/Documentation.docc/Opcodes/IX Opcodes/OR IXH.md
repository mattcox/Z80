# OR IXH

Bitwise OR `A` with `IXH`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the high bits of the value in register `IX`.

The `A` register is updated with the result of the bitwise OR operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B4 | OR IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |