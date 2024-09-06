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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |