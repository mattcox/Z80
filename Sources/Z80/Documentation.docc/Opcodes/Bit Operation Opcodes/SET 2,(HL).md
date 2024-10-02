# SET 2,(HL)

Set bit 2 of memory at `HL`.

## Overview

Sets bit 2 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 2 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D6 | SET 2,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |