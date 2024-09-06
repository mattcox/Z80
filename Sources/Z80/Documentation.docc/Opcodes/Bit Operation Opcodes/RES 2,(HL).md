# RES 2,(HL)

Reset bit 2 of value at `HL`.

## Overview

Resets bit 2 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 2 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | RES 2,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |