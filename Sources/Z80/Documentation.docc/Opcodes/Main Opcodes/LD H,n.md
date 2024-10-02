# LD H,n

Load constant into `H`.

## Overview

Loads the provided 8-bit constant value into the `H` register.

The `H` register is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 26 | LD H,n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |