# LD HL,(nn)

Load value at address into `HL`.

## Overview

Loads the value from the provided 16-bit address into the `HL` register.

The `HL` register is updated with the value from the memory location pointed to by the provided 16-bit address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2A | LD HL,(nn) | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |