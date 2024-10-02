# LD BC,nn

Load constant into `BC`.

## Overview

Loads the provided 16-bit constant value into the `BC` register.

The `BC` register is updated with the provided 16-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 01 | LD BC,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |