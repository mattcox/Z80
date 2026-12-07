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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |