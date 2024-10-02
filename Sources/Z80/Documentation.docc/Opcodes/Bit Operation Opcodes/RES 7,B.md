# RES 7,B

Reset bit 7 of `B`.

## Overview

Resets bit 7 of the value in register `B` to 0.

The value in register `B` is updated with bit 7 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B8 | RES 7,B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |