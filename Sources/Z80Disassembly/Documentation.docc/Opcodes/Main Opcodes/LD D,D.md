# LD D,D

Copy `D` to `D`.

## Overview

Copies the value in register `D` to register `D`.

This operation effectively does nothing as it copies the value of register `D` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 52 | LD D,D | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |