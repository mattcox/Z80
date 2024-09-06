# AND IXL

Bitwise AND `A` with `IXL`.

## Overview

Performs a bitwise AND operation between the value in register `A` and the low bits of the value in register `IX`.

The `A` register is updated with the result of the bitwise AND operation.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A5 | AND IXL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Set |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |