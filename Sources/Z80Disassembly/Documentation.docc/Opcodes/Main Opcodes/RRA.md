# RRA

Rotate `A` right through carry.

## Overview

Rotate the contents of the `A` register right through the carry flag.

The previous state of the carry flag is moved into bit 7 of `A`, and the previous bit 0 of `A` is moved into the carry flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1F | RRA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set to the least significant bit of the `A` register. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |