# LD (nn),DE

Store `DE` at address.

## Overview

Stores the value in the `DE` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `DE` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 53 | LD (nn),DE | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |