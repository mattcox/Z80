# OUTI

Output to port `C` from `HL`, increment `HL` and decrement `B`.

## Overview

Writes a byte from the memory location pointed to by the `HL` register to the port address specified by the `C` register.

Increments the `HL` register and decrements the `B` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A3 | OUTI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Undefined |
| N | Set |
| PV | Undefined |
| S | Undefined |
| Z | Exceptional |