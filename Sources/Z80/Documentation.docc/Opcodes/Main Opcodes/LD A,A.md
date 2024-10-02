# LD A,A

Copy `A` to `A`.

## Overview

Copies the value in register `A` to register `A`.

This operation effectively does nothing as it copies the value of register `A` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7F | LD A,A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |