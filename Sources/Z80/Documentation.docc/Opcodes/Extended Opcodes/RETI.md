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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |