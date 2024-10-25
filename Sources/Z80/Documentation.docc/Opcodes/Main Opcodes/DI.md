# DI

Disable interrupts.

## Overview

Disables interrupts by clearing the interrupt enable flip-flop.

Interrupts are not recognized until re-enabled.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F3 | DI | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |