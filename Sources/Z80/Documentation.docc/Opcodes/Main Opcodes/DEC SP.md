# DEC SP

Decrements `SP` by one.

## Overview

Decrements the value of register `SP` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3B | DEC SP | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Set as decrement is a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |