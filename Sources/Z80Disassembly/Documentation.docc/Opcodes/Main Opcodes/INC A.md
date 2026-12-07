# INC A

Increment `A` by one.

## Overview

Increments the value of register `A` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3C | INC A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set if there is a carry from bit 3 to bit 4 during the increment. Unset otherwise. |
| Add/Subtract (N) | Unset as increment is an addition. |
| Parity/Overflow (PV) | Set if the increment causes an overflow, Unset otherwise. |
| Sign (S) | Set if the result of the increment is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0 after being incremented. Unset otherwise. |