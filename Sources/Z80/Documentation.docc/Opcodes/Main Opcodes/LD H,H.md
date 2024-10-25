# LD H,H

Copy `H` to `H`.

## Overview

Copies the value in register `H` to register `H`.

This operation effectively does nothing as it copies the value of register `H` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 64 | LD H,H | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |