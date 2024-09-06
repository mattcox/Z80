# LD A,(nn)

Load value at address into `A`.

## Overview

Loads the value from the provided 16-bit address into the `A` register.

The `A` register is updated with the value from the memory location pointed to by the provided 16-bit address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3A | LD A,(nn) | 13 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |