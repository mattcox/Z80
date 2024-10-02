# RES 7,H

Reset bit 7 of `H`.

## Overview

Resets bit 7 of the value in register `H` to 0.

The value in register `H` is updated with bit 7 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BC | RES 7,H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |