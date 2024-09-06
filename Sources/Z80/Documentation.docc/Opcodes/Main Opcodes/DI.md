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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |