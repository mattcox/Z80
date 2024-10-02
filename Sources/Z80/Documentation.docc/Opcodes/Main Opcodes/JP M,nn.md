# JP M,nn

Jump if sign flag is set.

## Overview

Jumps to the provided 16-bit constant value if the sign flag is set.

The program counter is set to the provided 16-bit constant value if the sign flag is set. If the sign flag is not set, the instruction following this one is executed.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FA | JP M,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |