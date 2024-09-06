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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |