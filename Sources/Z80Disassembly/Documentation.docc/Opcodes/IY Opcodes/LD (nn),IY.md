# LD (nn),IY

Store `IY` at address.

## Overview

Stores the value in the `IY` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `IY` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 22 | LD (nn),IY | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |