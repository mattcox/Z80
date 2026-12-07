# CPL

Complement `A`.

## Overview

The contents of the `A` register are replaced by their one's complement.

This is the equvalent of a bitwise `NOT` operation, where any 1 bit becomes 0, and any 0 bit becomes 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2F | CPL | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Set. |
| Add/Subtract (N) | Set to indicate a negation-like operation was performed. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |