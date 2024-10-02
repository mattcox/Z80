# LD (BC),A

Store `A` at `BC`.

## Overview

Stores the value in register `A` at the memory location pointed to by the `BC` register.

The memory location pointed to by the `BC` register is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 02 | LD (BC),A | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |