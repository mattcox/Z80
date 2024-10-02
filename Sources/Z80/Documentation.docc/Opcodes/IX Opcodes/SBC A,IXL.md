# SBC A,IXL

Subtract `IXL` and carry from `A`.

## Overview

Subtracts the low bits of the value in register `IX` and the carry flag from register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9D | SBC A,IXL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |