# SET 5,D

Set bit 5 of `D`.

## Overview

Sets bit 5 of register `D`.

The operation forces bit 5 of register `D` to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EA | SET 5,D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |