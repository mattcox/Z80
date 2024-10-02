# LD H,H

Copy `H` to `H`.

## Overview

Copies the value in register `H` to register `H`.

This operation effectively does nothing as it copies the value of register `H` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 64 | LD H,H | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |