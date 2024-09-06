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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |