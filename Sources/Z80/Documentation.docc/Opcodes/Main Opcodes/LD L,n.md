# LD L,n

Load constant into `L`.

## Overview

Loads the provided 8-bit constant value into the `L` register.

The `L` register is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2E | LD L,n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |