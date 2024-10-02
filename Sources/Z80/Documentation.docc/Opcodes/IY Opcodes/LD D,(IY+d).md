# LD D,(IY+d)

Load value at `IY` plus offset into `D`.

## Overview

Loads the value from the memory location pointed to by the `IY` register plus the signed offset into register `D`.

The `D` register is updated with the value from the memory location pointed to by the `IY` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 56 | LD D,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |