# DEC DE

Decrement `DE` by one.

## Overview

Decrements the value of register pair `DE` by one.

Both the `D` and `E` registers are treated as a single 16-bit value and decremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1B | DEC DE | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Set as decrement is a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |