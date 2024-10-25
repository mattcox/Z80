# SET 7,H

Set bit 7 of `H`.

## Overview

Sets bit 7 of register `H`.

The operation forces bit 7 of register `H` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FC | SET 7,H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |