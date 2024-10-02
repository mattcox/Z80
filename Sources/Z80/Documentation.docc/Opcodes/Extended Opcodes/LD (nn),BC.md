# LD (nn),BC

Store `BC` at address.

## Overview

Stores the value in the `BC` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 43 | LD (nn),BC | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |