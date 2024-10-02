# SET 1,(IX+d)

Set bit 1 of memory at `IX` + offset.

## Overview

Sets bit 1 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The operation forces bit 1 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CE | SET 1,(IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |