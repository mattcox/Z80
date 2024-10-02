# SET 1,(HL)

Set bit 1 of memory at `HL`.

## Overview

Sets bit 1 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 1 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CE | SET 1,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |