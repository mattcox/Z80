# SET 2,C

Set bit 2 of `C`.

## Overview

Sets bit 2 of register `C`.

The operation forces bit 2 of register `C` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D1 | SET 2,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |