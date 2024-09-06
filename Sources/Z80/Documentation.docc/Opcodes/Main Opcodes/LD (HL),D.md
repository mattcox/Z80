# LD (HL),D

Store `D` at `HL`.

## Overview

Stores the value in register `D` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `D`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 72 | LD (HL),D | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |