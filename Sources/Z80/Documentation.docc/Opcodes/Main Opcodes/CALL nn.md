# CALL nn

Call subroutine at 16-bit value.

## Overview

Calls the subroutine at the 16-bit constant value.

The 16-bit constant value is loaded into the program counter, and the current program counter is pushed onto the stack. This allows for an unconditional subroutine call.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CD | CALL nn | 17 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |