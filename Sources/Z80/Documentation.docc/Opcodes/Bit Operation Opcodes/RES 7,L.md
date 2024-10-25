# RES 7,L

Reset bit 7 of `L`.

## Overview

Resets bit 7 of the value in register `L` to 0.

The value in register `L` is updated with bit 7 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BD | RES 7,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |