# RLA

Rotate `A` left through carry.

## Overview

Rotate the contents of the `A` register left through the carry flag.

The previous state of the carry flag is moved into bit 0 of `A`, and the previous bit 7 of `A` is moved into the carry flag.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 17 | RLA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |