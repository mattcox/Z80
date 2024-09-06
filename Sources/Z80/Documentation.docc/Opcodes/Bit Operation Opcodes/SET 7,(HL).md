# SET 7,(HL)

Set bit 7 of memory at `HL`.

## Overview

Sets bit 7 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 7 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FE | SET 7,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |