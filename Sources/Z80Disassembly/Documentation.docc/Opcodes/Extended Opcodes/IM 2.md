# IM 2

Sets the interrupt mode to 2.

## Overview

Sets the interrupt mode to 2.

When in this mode, the CPU responds to interrupts by using a vector supplied by the external device to jump to an interrupt service routine.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5E, 7E | IM 2 | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |