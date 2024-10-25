# LD A,(BC)

Load value at `BC` into `A`.

## Overview

Loads the value from the memory location pointed to by the `BC` register into register `A`.

The `A` register is updated with the value from the memory location pointed to by the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0A | LD A,(BC) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |