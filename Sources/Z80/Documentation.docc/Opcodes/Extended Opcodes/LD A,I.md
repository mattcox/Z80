# LD A,I

Copy `I` to `A`.

## Overview

Copies the value in register `I` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 57 | LD A,I | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | Set if an interrupt request has occurred since the last ``EI`` instruction. Unset otherwise. |
| Sign (S) | Set if the value copied into `A` is negative. Unset otherwise. |
| Zero (Z) | Set if the value loaded into `A` is 0. Unset otherwise. |