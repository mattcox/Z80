# LD (IX+d),H

Store `H` at `IX` plus offset.

## Overview

Stores the value in register `H` at the memory location pointed to by the `IX` register plus the signed offset.

The memory location pointed to by the `IX` register plus the signed offset is updated with the value from register `H`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 74 | LD (IX+d),H | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |