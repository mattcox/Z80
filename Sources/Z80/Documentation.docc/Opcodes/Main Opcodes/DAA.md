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
| C | Exceptional |
| H | Exceptional |
| N | Unaffected |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |