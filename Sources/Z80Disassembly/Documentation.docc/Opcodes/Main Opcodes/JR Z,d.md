# JR Z,d

Jump relative by signed offset if zero.

## Overview

Jumps to the address specified by the signed 8-bit offset if the zero flag is set.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 28 | JR Z,d | 12/7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |