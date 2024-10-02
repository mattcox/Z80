# SLA (IY+d),B

Shift memory at `IY` + offset left, stores in `B`. MSB to carry.

## Overview

Shifts the bits of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset one position to the left, storing the result in the `B` register. The least significant bit is set to 0 and the most significant bit is shifted into the carry flag.

The shift operation effectively multiplies the byte at the memory location by 2 and stores the result back in the same location, setting the carry flag to the original most significant bit.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 20 | SLA (IY+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |