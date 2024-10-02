# LD E,(IY+d)

Load value at `IY` plus offset into `E`.

## Overview

Loads the value from the memory location pointed to by the `IY` register plus the signed offset into register `E`.

The `E` register is updated with the value from the memory location pointed to by the `IY` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5E | LD E,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |