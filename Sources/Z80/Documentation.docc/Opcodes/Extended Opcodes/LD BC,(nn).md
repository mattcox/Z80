# LD BC,(nn)

Load value at address into `BC`.

## Overview

Loads the value from the provided 16-bit address into the `BC` register.

The `BC` register is updated with the value from the memory location pointed to by the provided 16-bit address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4B | LD BC,(nn) | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |