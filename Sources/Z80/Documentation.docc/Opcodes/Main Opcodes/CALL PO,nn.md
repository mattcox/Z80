# CALL PO,nn

Call subroutine at 16-bit value if parity overflow not set.

## Overview

Calls the subroutine at the 16-bit constant value if the parity overflow flag is not set.

The 16-bit constant value is loaded into the program counter if the parity overflow flag is not set, and the current program counter is pushed onto the stack. This allows for conditional subroutine calls based on the parity overflow flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E4 | CALL PO,nn | 17/10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |