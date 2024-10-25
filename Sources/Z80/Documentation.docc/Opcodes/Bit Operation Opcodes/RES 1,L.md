# RES 1,L

Reset bit 1 of `L`.

## Overview

Resets bit 1 of the value in register `L` to 0.

The value in register `L` is updated with bit 1 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8D | RES 1,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |