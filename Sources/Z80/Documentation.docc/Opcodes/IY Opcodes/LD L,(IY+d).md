# LD L,(IY+d)

Load value at `IY` plus offset into `L`.

## Overview

Loads the value from the memory location pointed to by the `IY` register plus the signed offset into register `L`.

The `L` register is updated with the value from the memory location pointed to by the `IY` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6E | LD L,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |