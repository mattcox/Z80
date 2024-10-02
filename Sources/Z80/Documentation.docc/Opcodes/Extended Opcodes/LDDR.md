# LDDR

Repeat `LDD` until `BC` is zero.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Decrements the `HL`, `DE`, and `BC` registers. Repeats until the `BC` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B8 | LDDR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Reset |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |