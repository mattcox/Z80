# SET 5,(HL)

Set bit 5 of memory at `HL`.

## Overview

Sets bit 5 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 5 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EE | SET 5,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |