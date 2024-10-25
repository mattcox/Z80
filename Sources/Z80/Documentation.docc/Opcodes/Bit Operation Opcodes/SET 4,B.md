# SET 4,B

Set bit 4 of `B`.

## Overview

Sets bit 4 of register `B`.

The operation forces bit 4 of register `B` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E0 | SET 4,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |