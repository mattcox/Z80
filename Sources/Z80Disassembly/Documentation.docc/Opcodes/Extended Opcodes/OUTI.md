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
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset indicating an increment. |
| Parity/Overflow (PV) | Undefined. |
| Sign (S) | Undefined. |
| Zero (Z) | Set if the value in register `B` after the operation is 0. Unset otherwise. |