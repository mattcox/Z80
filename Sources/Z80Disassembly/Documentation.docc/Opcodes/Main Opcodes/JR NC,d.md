# JR NC,d

Jump relative by signed offset if not carry.

## Overview

Jumps to the address specified by the signed 8-bit offset if the carry flag is not set.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 30 | JR NC,d | 12/7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |