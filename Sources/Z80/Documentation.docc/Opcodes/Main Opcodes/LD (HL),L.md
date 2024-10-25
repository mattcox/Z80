# LD (HL),L

Store `L` at `HL`.

## Overview

Stores the value in register `L` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 75 | LD (HL),L | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |