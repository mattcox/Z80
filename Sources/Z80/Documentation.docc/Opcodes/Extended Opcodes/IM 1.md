# IM 1

Sets the interrupt mode to 1.

## Overview

Sets the interrupt mode to 1.

When in this mode, the CPU responds to interrupts by executing a restart to address 0x0038.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 56, 6E, 76 | IM 1 | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |