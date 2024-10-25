# SET 5,A

Set bit 5 of `A`.

## Overview

Sets bit 5 of register `A`.

The operation forces bit 5 of register `A` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EF | SET 5,A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |