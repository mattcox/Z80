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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |