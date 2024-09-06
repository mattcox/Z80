# SBC A,IYL

Subtract `IYL` and carry from `A`.

## Overview

Subtracts the low bits of the value in register `IY` and the carry flag from register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9D | SBC A,IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |