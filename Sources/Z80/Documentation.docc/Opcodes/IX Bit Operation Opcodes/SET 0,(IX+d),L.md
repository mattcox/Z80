# SET 0,(IX+d),L

Set bit 0 of memory at `IX` + offset, storing result in `L`.

## Overview

Sets bit 0 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset, and stores result in register `L`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C5 | SET 0,(IX+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |