# POP BC

Pop stack into `BC`.

## Overview

Pops the top two bytes from the stack into register pair `BC`.

The low byte is loaded into the `C` register and the high byte into the `B` register. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C1 | POP BC | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |