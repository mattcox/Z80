# PUSH AF

Push `AF` onto stack.

## Overview

Pushes the contents of register pair `AF` onto the stack.

The stack pointer is decremented twice, and the high byte of `AF` is stored at the new stack pointer address, followed by the low byte.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F5 | PUSH AF | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |