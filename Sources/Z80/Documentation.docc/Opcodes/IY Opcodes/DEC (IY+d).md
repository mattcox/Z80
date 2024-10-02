# DEC (IY+d)

Decrements memory at `IY` + offset by one.

## Overview

Decrements the value at the memory location specified by the sum of index register `IY` and the signed 8-bit offset by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 35 | DEC (IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |