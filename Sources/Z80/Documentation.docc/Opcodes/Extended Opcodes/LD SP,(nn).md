# LD SP,(nn)

Load value at address into `SP`.

## Overview

Loads the value from the provided 16-bit address into the `SP` register.

The `SP` register is updated with the value from the memory location pointed to by the provided 16-bit address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7B | LD SP,(nn) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |