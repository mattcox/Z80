# LD (IY+d),E

Store `E` at `IY` plus offset.

## Overview

Stores the value in register `E` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `E`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 73 | LD (IY+d),E | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |