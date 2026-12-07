# RES 4,A

Reset bit 4 of `A`.

## Overview

Resets bit 4 of the value in register `A` to 0.

The value in register `A` is updated with bit 4 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A7 | RES 4,A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |