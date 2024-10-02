# LD IX,nn

Load constant into `IX`.

## Overview

Loads the provided 16-bit constant value into the `IX` register.

The `IX` register is updated with the provided 16-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 21 | LD IX,nn | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |