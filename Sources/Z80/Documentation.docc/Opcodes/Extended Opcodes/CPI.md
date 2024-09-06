# CPI

Compare `A` with memory at `HL`, increment `HL` and decrement `BC`.

## Overview

Compares a byte from the memory location pointed to by the `HL` register with the value in register `A`.

Increments the `HL` register and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A1 | CPI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | Set |
| PV | Exceptional |
| S | As Defined |
| Z | As Defined |