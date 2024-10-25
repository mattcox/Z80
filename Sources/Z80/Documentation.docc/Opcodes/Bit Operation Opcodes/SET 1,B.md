# SET 1,B

Set bit 1 of `B`.

## Overview

Sets bit 1 of register `B`.

The operation forces bit 1 of register `B` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C8 | SET 1,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |