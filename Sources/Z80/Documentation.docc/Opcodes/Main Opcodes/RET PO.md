# RET PO

Return if parity/overflow flag is not set.

## Overview

Returns from a subroutine if the parity/overflow flag is not set.

If the parity/overflow flag is not set, the program counter is loaded with the value at the top of the stack, effectively returning from the subroutine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E0 | RET PO | 11/5 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |