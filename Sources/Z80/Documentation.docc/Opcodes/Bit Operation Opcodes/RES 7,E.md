# RES 7,E

Reset bit 7 of `E`.

## Overview

Resets bit 7 of the value in register `E` to 0.

The value in register `E` is updated with bit 7 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BB | RES 7,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |