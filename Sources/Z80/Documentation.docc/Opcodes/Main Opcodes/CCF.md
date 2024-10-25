# CCF

Complement carry flag

## Overview

Toggles the carry flag.

If the carry flag is set, it is cleared. If it is cleared, it is set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3F | CCF | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Inverted, so if it is set it will be unset, and if unset it will be set. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |