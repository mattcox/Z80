# INC (HL)

Increment memory at `HL` by one.

## Overview

Increments the value of the memory pointed to by register `HL` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 34 | INC (HL) | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |