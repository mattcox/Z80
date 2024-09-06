# LD H,(HL)

Load value at `HL` into `H`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `H`.

The `H` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 66 | LD H,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |