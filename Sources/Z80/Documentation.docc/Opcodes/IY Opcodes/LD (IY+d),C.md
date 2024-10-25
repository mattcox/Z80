# LD (IY+d),C

Store `C` at `IY` plus offset.

## Overview

Stores the value in register `C` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 71 | LD (IY+d),C | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |