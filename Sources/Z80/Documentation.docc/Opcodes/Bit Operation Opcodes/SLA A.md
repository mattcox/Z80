# SLA A

Shift `A` left, MSB to carry.

## Overview

Shifts the bits of register `A` one position to the left. The least significant bit is set to 0 and the most significant bit is shifted into the carry flag.

The shift operation effectively multiplies the value of `A` by 2 and stores the result back in `A`, setting the carry flag to the original most significant bit.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 27 | SLA A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |