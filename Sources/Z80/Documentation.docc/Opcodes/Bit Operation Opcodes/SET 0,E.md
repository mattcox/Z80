# SET 0,E

Set bit 0 of `E`.

## Overview

Sets bit 0 of register `E`.

The operation forces bit 0 of register `E` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C3 | SET 0,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |