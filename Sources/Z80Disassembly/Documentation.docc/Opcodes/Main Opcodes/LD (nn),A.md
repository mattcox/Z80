# LD (nn),A

Store `A` at address.

## Overview

Stores the value in register `A` at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 32 | LD (nn),A | 13 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |