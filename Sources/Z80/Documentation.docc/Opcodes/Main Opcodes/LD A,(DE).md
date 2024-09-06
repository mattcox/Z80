# LD A,(DE)

Load value at `DE` into `A`.

## Overview

Loads the value from the memory location pointed to by the `DE` register into register `A`.

The `A` register is updated with the value from the memory location pointed to by the `DE` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1A | LD A,(DE) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |