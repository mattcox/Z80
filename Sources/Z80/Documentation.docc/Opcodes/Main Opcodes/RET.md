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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |