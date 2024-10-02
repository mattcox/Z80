# INC C

Increment `C` by one.

## Overview

Increments the value of register `C` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0C | INC C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |