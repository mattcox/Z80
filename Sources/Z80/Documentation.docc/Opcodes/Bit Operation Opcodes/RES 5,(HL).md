# RES 5,(HL)

Reset bit 5 of value at `HL`.

## Overview

Resets bit 5 of the value at the memory location pointed to by the `HL` register to 0.

The memory location pointed to by the `HL` register is updated with bit 5 set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AE | RES 5,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |