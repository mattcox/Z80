# JP NC,nn

Jump if carry flag is not set.

## Overview

Jumps to the provided 16-bit constant value if the carry flag is not set.

The program counter is set to the provided 16-bit constant value if the carry flag is not set. If the carry flag is set, the instruction following this one is executed.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D2 | JP NC,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |