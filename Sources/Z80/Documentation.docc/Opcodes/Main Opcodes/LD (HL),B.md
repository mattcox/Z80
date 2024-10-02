# LD (HL),B

Store `B` at `HL`.

## Overview

Stores the value in register `B` at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the value from register `B`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 70 | LD (HL),B | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |