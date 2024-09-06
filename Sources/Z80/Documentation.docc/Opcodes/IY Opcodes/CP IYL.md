# CP IYL

Compare `A` with `IYL`.

## Overview

Compares the value of the low bits in register `IY` with the value in register `A`.

The comparison is performed by subtracting the low bits of `IY` from `A` and setting the flags accordingly without storing the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BD | CP IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |