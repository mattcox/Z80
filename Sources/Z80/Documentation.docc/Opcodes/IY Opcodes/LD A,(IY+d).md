# LD A,(IY+d)

Load value at `IY` plus offset into `A`.

## Overview

Loads the value from the memory location pointed to by the `IY` register plus the signed offset into register `A`.

The `A` register is updated with the value from the memory location pointed to by the `IY` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7E | LD A,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |