# IND

Input from port `C`, store in `HL`, decrement `HL` and `B`.

## Overview

Reads a byte from the port address specified by register `C` into the memory location pointed to by the `HL` register.

Decrements the `HL` and `B` registers.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AA | IND | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Undefined |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | Exceptional |