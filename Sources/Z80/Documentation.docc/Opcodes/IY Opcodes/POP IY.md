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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |