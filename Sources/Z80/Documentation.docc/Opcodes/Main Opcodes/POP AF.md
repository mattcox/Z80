# POP AF

Pop stack into `AF`.

## Overview

Pops the top two bytes from the stack into register pair `AF`.

The low byte is loaded into the `F` register and the high byte into the `A` register. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F1 | POP AF | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |