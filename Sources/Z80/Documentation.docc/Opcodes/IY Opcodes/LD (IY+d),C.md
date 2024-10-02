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
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |