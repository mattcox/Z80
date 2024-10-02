# LD DE,nn

Load constant into `DE`.

## Overview

Loads the provided 16-bit constant value into the `DE` register.

The `DE` register is updated with the provided 16-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 11 | LD DE,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |