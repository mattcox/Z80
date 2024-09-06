# RETN

Return from non-maskable interrupt.

## Overview

Return from non-maskable interrupt.

The program counter is loaded with the value on the stack, and the stack pointer is incremented by two. Restores the interrupt status.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 45, 55, 5D, 65, 6D, 75, 7D | RETN | 14 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |