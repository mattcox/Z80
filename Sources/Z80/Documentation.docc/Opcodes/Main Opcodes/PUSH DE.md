# PUSH DE

Push `DE` onto stack.

## Overview

Pushes the contents of register pair `DE` onto the stack.

The stack pointer is decremented twice, and the high byte of `DE` is stored at the new stack pointer address, followed by the low byte.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D5 | PUSH DE | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |