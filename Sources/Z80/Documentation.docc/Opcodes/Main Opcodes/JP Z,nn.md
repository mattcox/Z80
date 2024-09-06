# JP Z,nn

Jump if zero flag is set.

## Overview

Jumps to the provided 16-bit constant value if the zero flag is set.

The program counter is set to the provided 16-bit constant value if the zero flag is set. If the zero flag is not set, the instruction following this one is executed.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CA | JP Z,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |