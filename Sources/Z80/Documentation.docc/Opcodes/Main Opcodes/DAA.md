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
| Carry (C) | Exceptional |
| Half Carry (H) | Exceptional |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |