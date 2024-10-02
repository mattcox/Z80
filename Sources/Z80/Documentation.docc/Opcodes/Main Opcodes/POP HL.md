# POP HL

Pop stack into `HL`.

## Overview

Pops the top two bytes from the stack into register pair `HL`.

The low byte is loaded into the `L` register and the high byte into the `H` register. The stack pointer is incremented twice.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E1 | POP HL | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |