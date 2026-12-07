# JP PE,nn

Jump if parity/overflow flag is set.

## Overview

Jumps to the provided 16-bit constant value if the parity/overflow flag is set.

The program counter is set to the provided 16-bit constant value if the parity/overflow flag is set. If the parity/overflow flag is not set, the instruction following this one is executed.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EA | JP PE,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |