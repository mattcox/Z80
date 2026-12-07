# POP DE

Pop stack into `DE`.

## Overview

Pops the top two bytes from the stack into register pair `DE`.

The low byte is loaded into the `E` register and the high byte into the `D` register. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D1 | POP DE | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |