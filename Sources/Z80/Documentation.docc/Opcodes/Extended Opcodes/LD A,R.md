# LD A,R

Copy `R` to `A`.

## Overview

Copies the value in register `R` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5F | LD A,R | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Exceptional |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |