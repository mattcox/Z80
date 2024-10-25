# SET 4,(IY+d),E

Set bit 4 of memory at `IY` + offset, storing result in `E`.

## Overview

Sets bit 4 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset, and stores result in register `E`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E3 | SET 4,(IY+d),E | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |