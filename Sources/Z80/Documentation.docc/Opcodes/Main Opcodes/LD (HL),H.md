# LD (HL),H

Store `H` at `HL`.

## Overview

Stores the value in register `H` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `H`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 74 | LD (HL),H | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |