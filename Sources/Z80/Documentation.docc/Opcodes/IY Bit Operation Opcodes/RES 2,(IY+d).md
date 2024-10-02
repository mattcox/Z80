# RES 2,(IY+d)

Reset bit 2 of value at `IY` plus offset.

## Overview

Resets bit 2 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0.

The memory location pointed to by the `IY` register plus the signed offset is updated with bit 2 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | RES 2,(IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |