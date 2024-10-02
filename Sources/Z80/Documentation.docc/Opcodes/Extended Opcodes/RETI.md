# RETI

Return from interrupt.

## Overview

Return from interrupt.

The program counter is loaded with the value on the stack, and the stack pointer is incremented by two.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4D | RETI | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |