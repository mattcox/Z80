# POP IX

Pop stack into `IX`.

## Overview

Pops the top two bytes from the stack into index register `IX`.

The low byte is loaded into the low byte of `IX` and the high byte into the high byte of `IX`. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E1 | POP IX | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |