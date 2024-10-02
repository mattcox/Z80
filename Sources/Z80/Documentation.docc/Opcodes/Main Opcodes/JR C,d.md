# JR C,d

Jump relative by signed offset if carry.

## Overview

Jumps to the address specified by the signed 8-bit offset if the carry flag is set.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 38 | JR C,d | 12/7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |