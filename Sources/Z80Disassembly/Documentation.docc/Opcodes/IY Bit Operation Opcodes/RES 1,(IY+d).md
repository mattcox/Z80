# RES 1,(IY+d)

Reset bit 1 of value at `IY` plus offset.

## Overview

Resets bit 1 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0.

The memory location pointed to by the `IY` register plus the signed offset is updated with bit 1 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8E | RES 1,(IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |