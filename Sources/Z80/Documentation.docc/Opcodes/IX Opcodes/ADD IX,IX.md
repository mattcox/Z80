# ADD IX,IX

Adds `IX` to `IX`.

## Overview

Adds the value of the `IX` register to the `IX` register.

As the source and destination of the addition are the same, this effectively doubles the value in the `IX` register. The `IX` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 29 | ADD IX,IX | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a carry from bit 11 to bit 12 during the increment. Unset otherwise. |
| Add/Subtract (N) | Unset indicating addition. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |