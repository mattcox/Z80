# LD L,(HL)

Load value at `HL` into `L`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `L`.

The `L` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6E | LD L,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |