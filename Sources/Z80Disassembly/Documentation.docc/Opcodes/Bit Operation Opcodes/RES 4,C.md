# RES 4,C

Reset bit 4 of `C`.

## Overview

Resets bit 4 of the value in register `C` to 0.

The value in register `C` is updated with bit 4 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A1 | RES 4,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |