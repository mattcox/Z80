# LD A,I

Copy `I` to `A`.

## Overview

Copies the value in register `I` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 57 | LD A,I | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Exceptional |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |