# LD SP,nn

Load constant into `SP`.

## Overview

Loads the provided 16-bit constant value into the `SP` register.

The `SP` register is updated with the provided 16-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 31 | LD SP,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |