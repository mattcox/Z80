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
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |