# LD (HL),L

Store `L` at `HL`.

## Overview

Stores the value in register `L` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 75 | LD (HL),L | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |