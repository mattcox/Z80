# RRD

Rotate nibbles at `HL` through `A` right.

## Overview

Rotates the nibbles of the byte at the memory location pointed to by the `HL` register right through the accumulator `A`.

The low nibble of the byte at `HL` is exchanged with the low nibble of register `A`. The high nibble of register `A` is placed into the high nibble of the byte at `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 67 | RRD | 18 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Unset. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the operation is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the operation is 0. Unset otherwise. |