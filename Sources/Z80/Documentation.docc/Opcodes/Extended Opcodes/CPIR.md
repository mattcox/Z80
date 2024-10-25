# CPIR

Repeat `CPI` until match or `BC` is zero.

## Overview

Compares a byte from the memory location pointed to by the `HL` register with the value in register `A`.

Increments the `HL` register and decrements the `BC` register. Repeats until a match is found or the `BC` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B1 | CPIR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set if there is a carry from bit 3 to bit 4 during the operation. Unset otherwise. |
| Add/Subtract (N) | Set. |
| Parity/Overflow (PV) | Set if the result is 0. Unset otherwise. |
| Sign (S) | Set if the result is  negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |