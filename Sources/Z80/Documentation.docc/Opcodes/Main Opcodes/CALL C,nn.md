# CALL C,nn

Call subroutine at 16-bit value if carry.

## Overview

Calls the subroutine at the 16-bit constant value if the carry flag is set.

The 16-bit constant value is loaded into the program counter if the carry flag is set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the carry flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DC | CALL C,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |