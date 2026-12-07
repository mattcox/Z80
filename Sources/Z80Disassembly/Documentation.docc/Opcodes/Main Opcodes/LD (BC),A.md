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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |