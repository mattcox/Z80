# SET 4,L

Set bit 4 of `L`.

## Overview

Sets bit 4 of register `L`.

The operation forces bit 4 of register `L` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E5 | SET 4,L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |