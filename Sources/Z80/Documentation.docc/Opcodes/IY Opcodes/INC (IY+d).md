# INC (IY+d)

Increment memory at `IY` + offset by one.

## Overview

Increments the value at the memory location specified by the sum of index register `IY` and the signed 8-bit offset by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 34 | INC (IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |