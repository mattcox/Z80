# LD SP,nn

Load constant into `SP`.

## Overview

Loads the provided 16-bit constant value into the `SP` register.

The `SP` register is updated with the provided 16-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 31 | LD SP,nn | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |