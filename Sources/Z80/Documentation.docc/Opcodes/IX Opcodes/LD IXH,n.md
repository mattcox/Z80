# LD IXH,n

Load constant into `IXH`.

## Overview

Loads the provided 8-bit constant value into the high bits of the `IX` register.

The high bits of the `IX` register is updated with the provided 8-bit constant value.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 26 | LD IXH,n | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |