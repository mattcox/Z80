# RETN

Return from non-maskable interrupt.

## Overview

Return from non-maskable interrupt.

The program counter is loaded with the value on the stack, and the stack pointer is incremented by two. Restores the interrupt status.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 45, 55, 5D, 65, 6D, 75, 7D | RETN | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |