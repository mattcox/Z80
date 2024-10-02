# RET

Return.

## Overview

Returns from a subroutine.

The program counter is loaded with the value at the top of the stack, effectively returning from the subroutine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C9 | RET | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |