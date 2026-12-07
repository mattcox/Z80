# RES 6,C

Reset bit 6 of `C`.

## Overview

Resets bit 6 of the value in register `C` to 0.

The value in register `C` is updated with bit 6 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B1 | RES 6,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |