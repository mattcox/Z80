# PUSH BC

Push `BC` onto stack.

## Overview

Pushes the contents of register pair `BC` onto the stack.

The stack pointer is decremented twice, and the high byte of `BC` is stored at the new stack pointer address, followed by the low byte.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C5 | PUSH BC | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |