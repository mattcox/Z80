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
| Carry (C) | Set or unset based on the Flag value being popped. |
| Half Carry (H) | Set or unset based on the Flag value being popped. |
| Add/Subtract (N) | Set or unset based on the Flag value being popped. |
| Parity/Overflow (PV) | Set or unset based on the Flag value being popped. |
| Sign (S) | Set or unset based on the Flag value being popped. |
| Zero (Z) | Set or unset based on the Flag value being popped. |