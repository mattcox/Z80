# SET 3,(IX+d),A

Set bit 3 of memory at `IX` + offset, storing result in `A`.

## Overview

Sets bit 3 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset, and stores result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DF | SET 3,(IX+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |