# LD (nn),SP

Store `SP` at address.

## Overview

Stores the value in the `SP` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `SP` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 73 | LD (nn),SP | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |