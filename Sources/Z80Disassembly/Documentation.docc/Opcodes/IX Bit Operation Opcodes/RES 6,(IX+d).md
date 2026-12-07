# RES 6,(IX+d)

Reset bit 6 of value at `IX` plus offset.

## Overview

Resets bit 6 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0.

The memory location pointed to by the `IX` register plus the signed offset is updated with bit 6 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B6 | RES 6,(IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |