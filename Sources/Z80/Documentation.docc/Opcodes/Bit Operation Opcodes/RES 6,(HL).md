# RES 6,(HL)

Reset bit 6 of value at `HL`.

## Overview

Resets bit 6 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 6 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B6 | RES 6,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |