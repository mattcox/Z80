# RES 4,(HL)

Reset bit 4 of value at `HL`.

## Overview

Resets bit 4 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 4 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A6 | RES 4,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |