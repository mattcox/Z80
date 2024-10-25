# CALL NC,nn

Call subroutine at 16-bit value if no carry.

## Overview

Calls the subroutine at the 16-bit constant value if the carry flag is not set.

The 16-bit constant value is loaded into the program counter if the carry flag is not set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the carry flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D4 | CALL NC,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |