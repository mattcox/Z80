# NEG

Negate `A`.

## Overview

The contents of the `A` register are replaced by their two's complement.

This effectively negates the value in the `A` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 44, 4C, 54, 5C, 64, 6C, 74, 7C | NEG | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set indicating that a carry occurred. |
| Half Carry (H) | Set indicating that a half-carry occurred. |
| Add/Subtract (N) | Set indicating this a subtraction operation. |
| Parity/Overflow (PV) | Set if the result is zero. Unset otherwise. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |