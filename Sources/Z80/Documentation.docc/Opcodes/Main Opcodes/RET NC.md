# RET NC

Return if carry flag is not set.

## Overview

Returns from a subroutine if the carry flag is not set.

If the carry flag is not set, the program counter is loaded with the value at the top of the stack, effectively returning from the subroutine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D0 | RET NC | 11/5 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |