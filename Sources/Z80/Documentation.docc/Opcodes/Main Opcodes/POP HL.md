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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |