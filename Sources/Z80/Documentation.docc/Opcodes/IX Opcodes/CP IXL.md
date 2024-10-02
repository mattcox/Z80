# CP IXL

Compare `A` with `IXL`.

## Overview

Compares the value of the low bits in register `IX` with the value in register `A`.

The comparison is performed by subtracting the low bits of `IX` from `A` and setting the flags accordingly without storing the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BD | CP IXL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |