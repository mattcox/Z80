# DAA

Adjust `A` for BCD.

## Overview

Decimal Adjust Accumulator.

Adjusts the contents of the accumulator `A` to form a correct binary-coded decimal number after a binary addition or subtraction operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 27 | DAA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if the adjustment results in a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the increment is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0 after being adjusted. Unset otherwise. |