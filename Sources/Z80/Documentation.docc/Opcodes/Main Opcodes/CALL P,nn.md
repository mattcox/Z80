# CALL P,nn

Call subroutine at 16-bit value if positive.

## Overview

Calls the subroutine at the 16-bit constant value if the sign flag is not set.

The 16-bit constant value is loaded into the program counter if the sign flag is not set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the sign flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F4 | CALL P,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |