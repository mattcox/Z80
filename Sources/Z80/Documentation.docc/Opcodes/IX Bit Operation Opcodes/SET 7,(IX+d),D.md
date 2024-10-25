# SET 7,(IX+d),D

Set bit 7 of memory at `IX` + offset, storing result in `D`.

## Overview

Sets bit 7 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset, and stores result in register `D`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FA | SET 7,(IX+d),D | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |