# DEC IX

Decrements `IX` by one.

## Overview

Decrements the value of register `IX` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2B | DEC IX | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Set as decrement is a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |