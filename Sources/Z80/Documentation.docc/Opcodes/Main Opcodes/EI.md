# EI

Enable interrupts.

## Overview

Enable interrupts setting the interrupt enable flip-flop.

Interrupts are recognized after the execution of the next instruction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FB | EI | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |