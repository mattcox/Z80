# RES 3,C

Reset bit 3 of `C`.

## Overview

Resets bit 3 of the value in register `C` to 0.

The value in register `C` is updated with bit 3 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 99 | RES 3,C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |