# RES 4,E

Reset bit 4 of `E`.

## Overview

Resets bit 4 of the value in register `E` to 0.

The value in register `E` is updated with bit 4 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A3 | RES 4,E | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |