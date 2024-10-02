# DJNZ d

Decrement `B`, jump if not zero.

## Overview

Decrements the `B` register and if the `B` register is not zero, performs a relative jump by adding the signed 8-bit constant value to the program counter.

The signed 8-bit constant value is added to the program counter if `B` is not zero, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 10 | DJNZ d | 13/8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |