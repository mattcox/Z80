# LD E,E

Copy `E` to `E`.

## Overview

Copies the value in register `E` to register `E`.

This operation effectively does nothing as it copies the value of register `E` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5B | LD E,E | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |