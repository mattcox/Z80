# SET 7,(IX+d)

Set bit 7 of memory at `IX` + offset.

## Overview

Sets bit 7 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The operation forces bit 7 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FE | SET 7,(IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |