# SET 2,(IY+d),H

Set bit 2 of memory at `IY` + offset, storing result in `H`.

## Overview

Sets bit 2 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset, and stores result in register `H`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D4 | SET 2,(IY+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |