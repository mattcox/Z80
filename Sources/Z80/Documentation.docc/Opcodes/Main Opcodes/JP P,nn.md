# JP P,nn

Jump if sign flag is not set.

## Overview

Jumps to the provided 16-bit constant value if the sign flag is not set.

The program counter is set to the provided 16-bit constant value if the sign flag is not set. If the sign flag is set, the instruction following this one is executed.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F2 | JP P,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |