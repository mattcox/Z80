# LD IXH,B

Copy `B` to high byte of `IX`.

## Overview

Copies the value in register `B` to the high byte of the `IX` register.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 60 | LD IXH,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |