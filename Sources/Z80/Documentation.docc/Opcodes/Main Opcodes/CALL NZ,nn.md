# CALL NZ,nn

Call subroutine at 16-bit value if not zero.

## Overview

Calls the subroutine at the 16-bit constant value if the zero flag is not set.

The 16-bit constant value is loaded into the program counter if the zero flag is not set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the zero flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C4 | CALL NZ,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |