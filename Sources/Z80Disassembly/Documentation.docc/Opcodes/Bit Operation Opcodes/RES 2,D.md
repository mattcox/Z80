# RES 2,D

Reset bit 2 of `D`.

## Overview

Resets bit 2 of the value in register `D` to 0.

The value in register `D` is updated with bit 2 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 92 | RES 2,D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |