# RES 0,B

Reset bit 0 of `B`.

## Overview

Resets bit 0 of the value in register `B` to 0.

The value in register `B` is updated with bit 0 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 80 | RES 0,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |