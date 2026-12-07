# RES 5,E

Reset bit 5 of `E`.

## Overview

Resets bit 5 of the value in register `E` to 0.

The value in register `E` is updated with bit 5 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AB | RES 5,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |