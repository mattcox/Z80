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
| Carry (C) | Unaffected |
| Half Carry (H) | Set |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |