# LD IYL,IYL

Copy `IYL` to `IYL`.

## Overview

Copies the value in the low bits of register `IY` to the high bits of register `IY`.

This operation effectively does nothing as it copies the value of the low bits of register `IY` to itself.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6D | LD IYL,IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |