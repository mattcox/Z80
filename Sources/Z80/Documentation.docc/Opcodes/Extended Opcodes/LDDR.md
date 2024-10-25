# LDDR

Repeat `LDD` until `BC` is zero.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Decrements the `HL`, `DE`, and `BC` registers. Repeats until the `BC` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B8 | LDDR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | Set if the result in register `BC` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |