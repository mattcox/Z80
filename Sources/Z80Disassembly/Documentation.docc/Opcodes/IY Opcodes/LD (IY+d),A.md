# LD (IY+d),A

Store `A` at `IY` plus offset.

## Overview

Stores the value in register `A` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 77 | LD (IY+d),A | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |