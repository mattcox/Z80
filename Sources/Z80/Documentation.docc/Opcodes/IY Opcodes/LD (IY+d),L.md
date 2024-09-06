# LD (IY+d),L

Store `L` at `IY` plus offset.

## Overview

Stores the value in register `L` at the memory location pointed to by the `IY` register plus the signed offset.

The memory location pointed to by the `IY` register plus the signed offset is updated with the value from register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 75 | LD (IY+d),L | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |