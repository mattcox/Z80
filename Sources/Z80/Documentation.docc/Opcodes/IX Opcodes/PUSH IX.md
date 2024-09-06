# PUSH IX

Push `IX` onto stack.

## Overview

Pushes the contents of register pair `IX` onto the stack.

The stack pointer is decremented twice, and the high byte of `IX` is stored at the new stack pointer address, followed by the low byte.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E5 | PUSH IX | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |