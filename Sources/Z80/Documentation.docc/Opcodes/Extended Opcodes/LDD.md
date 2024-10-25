# LDD

Load and decrement.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Decrements the `HL` and `DE` registers, and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A8 | LDD | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set if the result in register `BC` is not zero after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |