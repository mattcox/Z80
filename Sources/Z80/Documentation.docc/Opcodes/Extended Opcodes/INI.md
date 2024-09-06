# INI

Input from port `C`, store in `HL`, increment `HL` and decrement `B`.

## Overview

Reads a byte from the port address specified by register `C` into the memory location pointed to by the `HL` register.

Increments the `HL` register and decrements the `B` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A2 | INI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Undefined |
| N | Set |
| PV | Undefined |
| S | Undefined |
| Z | Exceptional |