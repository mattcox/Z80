# LD A,A

Copy `A` to `A`.

## Overview

Copies the value in register `A` to register `A`.

This operation effectively does nothing as it copies the value of register `A` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7F | LD A,A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |