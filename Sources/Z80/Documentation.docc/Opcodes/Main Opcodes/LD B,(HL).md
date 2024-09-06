# LD B,(HL)

Load value at `HL` into `B`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `B`.

The `B` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 46 | LD B,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |