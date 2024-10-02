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
| Carry (C) | Unaffected |
| Half Carry (H) | Undefined |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | Exceptional |