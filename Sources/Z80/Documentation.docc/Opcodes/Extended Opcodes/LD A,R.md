# LD A,R

Copy `R` to `A`.

## Overview

Copies the value in register `R` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5F | LD A,R | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | Set if an interrupt request has occurred since the last ``LD A,I`` or ``LD A,R`` instruction. Unset otherwise. |
| Sign (S) | Set if the value copied into `A` is negative. Unset otherwise. |
| Zero (Z) | Set if the value loaded into `A` is 0. Unset otherwise. |