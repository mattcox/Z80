# LD E,(HL)

Load value at `HL` into `E`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `E`.

The `E` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5E | LD E,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |