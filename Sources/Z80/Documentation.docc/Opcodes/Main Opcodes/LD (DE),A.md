# LD (DE),A

Store `A` at `DE`.

## Overview

Stores the value in register `A` at the memory location pointed to by the `DE` register.

The memory location pointed to by the `DE` register is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 12 | LD (DE),A | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |