# IM 0

Sets the interrupt mode to 0.

## Overview

Sets the interrupt mode to 0.

When in this mode, the CPU responds to interrupts by executing the instructions provided by an external device.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 46, 4E, 66 | IM 0 | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |