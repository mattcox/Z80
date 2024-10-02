# SET 4,(IY+d)

Set bit 4 of memory at `IY` + offset.

## Overview

Sets bit 4 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset.

The operation forces bit 4 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E6 | SET 4,(IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |