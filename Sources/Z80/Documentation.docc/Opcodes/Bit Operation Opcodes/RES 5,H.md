# RES 5,H

Reset bit 5 of `H`.

## Overview

Resets bit 5 of the value in register `H` to 0.

The value in register `H` is updated with bit 5 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AC | RES 5,H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |