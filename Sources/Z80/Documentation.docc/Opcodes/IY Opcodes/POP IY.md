# POP IY

Pop stack into `IY`.

## Overview

Pops the top two bytes from the stack into index register `IY`.

The low byte is loaded into the low byte of `IY` and the high byte into the high byte of `IY`. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E1 | POP IY | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |