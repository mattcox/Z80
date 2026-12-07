# ADD IX,BC

Adds `BC` to `IX`.

## Overview

Adds the value of the `BC` register to the `IX` register.

The `IX` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 09 | ADD IX,BC | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a carry from bit 11 to bit 12 during the increment. Unset otherwise. |
| Add/Subtract (N) | Unset indicating addition. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |