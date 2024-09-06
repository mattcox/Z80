# LD (HL),C

Store `C` at `HL`.

## Overview

Stores the value in register `C` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 71 | LD (HL),C | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |