# LD C,(HL)

Load value at `HL` into `C`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `C`.

The `C` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4E | LD C,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |