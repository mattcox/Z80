# CALL M,nn

Call subroutine at 16-bit value if negative.

## Overview

Calls the subroutine at the 16-bit constant value if the sign flag is set.

The 16-bit constant value is loaded into the program counter if the sign flag is set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the sign flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FC | CALL M,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |