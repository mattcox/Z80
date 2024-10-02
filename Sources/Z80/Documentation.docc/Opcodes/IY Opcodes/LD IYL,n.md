# LD IYL,n

Load constant into `IYL`.

## Overview

Loads the provided 8-bit constant value into the low bits of the `IY` register.

The low bits of the `IY` register is updated with the provided 8-bit constant value.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2E | LD IYL,n | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |