# RES 0,E

Reset bit 0 of `E`.

## Overview

Resets bit 0 of the value in register `E` to 0.

The value in register `E` is updated with bit 0 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 83 | RES 0,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |