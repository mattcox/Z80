# RLD

Rotate nibbles at `HL` through `A` left.

## Overview

Rotates the nibbles of the byte at the memory location pointed to by the `HL` register left through the accumulator `A`.

The low nibble of the byte at `HL` is exchanged with the high nibble of register `A`. The low nibble of register `A` is placed into the low nibble of the byte at `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6F | RLD | 18 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |