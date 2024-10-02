# LD (IX+d),n

Store constant at `IX` plus offset.

## Overview

Stores the provided 8-bit constant value at the memory location pointed to by the `IX` register plus the signed offset.

The memory location pointed to by the `IX` register plus the signed offset is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 36 | LD (IX+d),n | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |