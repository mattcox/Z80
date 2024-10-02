# LD (IY+d),H

Store `H` at `IY` plus offset.

## Overview

Stores the value in register `H` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `H`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 74 | LD (IY+d),H | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |