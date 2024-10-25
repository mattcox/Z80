# LD D,(IX+d)

Load value at `IX` plus offset into `D`.

## Overview

Loads the value from the memory location pointed to by the `IX` register plus the signed offset into register `D`.

The `D` register is updated with the value from the memory location pointed to by the `IX` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 56 | LD D,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |