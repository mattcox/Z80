# LDI

Load byte from `HL` to `DE`.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Increments the `HL` and `DE` registers, and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A0 | LDI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set if the result in register `B` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |