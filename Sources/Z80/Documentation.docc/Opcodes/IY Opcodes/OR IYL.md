# OR IYL

Bitwise OR `A` with `IYL`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the low bits of the value in register `IY`.

The `A` register is updated with the result of the bitwise OR operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B5 | OR IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |