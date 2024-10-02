# LD SP,HL

Copy `HL` to `SP`.

## Overview

Copies the value in the `HL` register to the stack pointer register `SP`.

The stack pointer register `SP` is updated with the value from the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F9 | LD SP,HL | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |