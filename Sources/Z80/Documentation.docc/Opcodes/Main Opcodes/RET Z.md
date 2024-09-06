# RET Z

Return if zero flag is set.

## Overview

Returns from a subroutine if the zero flag is set.

If the zero flag is set, the program counter is loaded with the value at the top of the stack, effectively returning from the subroutine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C8 | RET Z | 11/5 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |