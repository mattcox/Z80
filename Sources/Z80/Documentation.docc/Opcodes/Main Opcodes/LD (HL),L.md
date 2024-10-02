# LD (HL),L

Store `L` at `HL`.

## Overview

Stores the value in register `L` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `L`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 75 | LD (HL),L | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |