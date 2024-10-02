# LD (IY+d),B

Store `B` at `IY` plus offset.

## Overview

Stores the value in register `B` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `B`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 70 | LD (IY+d),B | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |