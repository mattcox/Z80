# LD (HL),E

Store `E` at `HL`.

## Overview

Stores the value in register `E` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `E`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 73 | LD (HL),E | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |