# RES 1,(HL)

Reset bit 1 of value at `HL`.

## Overview

Resets bit 1 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 1 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8E | RES 1,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |