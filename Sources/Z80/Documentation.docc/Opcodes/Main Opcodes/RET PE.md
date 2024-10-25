# RET PE

Return if parity/overflow flag is set.

## Overview

Returns from a subroutine if the parity/overflow flag is set.

If the parity/overflow flag is set, the program counter is loaded with the value at the top of the stack, effectively returning from the subroutine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E8 | RET PE | 11/5 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |