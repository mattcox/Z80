# SET 6,(HL)

Set bit 6 of memory at `HL`.

## Overview

Sets bit 6 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 6 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F6 | SET 6,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |