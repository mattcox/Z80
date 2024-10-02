# SLA H

Shift `H` left, MSB to carry.

## Overview

Shifts the bits of register `H` one position to the left. The least significant bit is set to 0 and the most significant bit is shifted into the carry flag.

The shift operation effectively multiplies the value of `H` by 2 and stores the result back in `H`, setting the carry flag to the original most significant bit.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 24 | SLA H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |