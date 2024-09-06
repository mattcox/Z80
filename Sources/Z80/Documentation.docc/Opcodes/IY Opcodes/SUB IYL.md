# SUB IYL

Subtracts `IYL` from `A`.

## Overview

Subtracts the low bits of the value in the `IY` register to the `A` register.

The `A` register is updated with the result of the subtraction.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 95 | SUB IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |