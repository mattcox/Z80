# LD IXH,IXH

Copy `IXH` to `IXH`.

## Overview

Copies the value in the high bits of register `IX` to the high bits of register `IX`.

This operation effectively does nothing as it copies the value of the high bits of register `IX` to itself.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 64 | LD IXH,IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |