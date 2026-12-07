# SLA (IY+d),L

Shift memory at `IY` + offset left, stores in `L`. MSB to carry.

## Overview

Shifts the bits of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset one position to the left, storing the result in the `L` register. The least significant bit is set to 0 and the most significant bit is shifted into the carry flag.

The shift operation effectively multiplies the byte at the memory location by 2 and stores the result back in the same location, setting the carry flag to the original most significant bit.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 25 | SLA (IY+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the the most signficant bit before the operation is 1. Unset otherwise. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |