# SET 5,(IX+d)

Set bit 5 of memory at `IX` + offset.

## Overview

Sets bit 5 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The operation forces bit 5 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EE | SET 5,(IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |