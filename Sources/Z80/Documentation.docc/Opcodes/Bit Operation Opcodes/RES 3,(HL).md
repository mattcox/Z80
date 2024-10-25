# RES 3,(HL)

Reset bit 3 of value at `HL`.

## Overview

Resets bit 3 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 3 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9E | RES 3,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |