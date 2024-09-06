# PUSH IY

Push `IY` onto stack.

## Overview

Pushes the contents of register pair `IY` onto the stack.

The stack pointer is decremented twice, and the high byte of `IY` is stored at the new stack pointer address, followed by the low byte.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E5 | PUSH IY | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |