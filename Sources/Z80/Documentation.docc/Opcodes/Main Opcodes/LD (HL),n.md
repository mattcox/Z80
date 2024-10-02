# LD (HL),n

Store constant at `HL`.

## Overview

Stores the provided 8-bit constant value at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 36 | LD (HL),n | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |