# LD (DE),A

Store `A` at `DE`.

## Overview

Stores the value in register `A` at the memory location pointed to by the `DE` register.

The memory location pointed to by the `DE` register is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 12 | LD (DE),A | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |