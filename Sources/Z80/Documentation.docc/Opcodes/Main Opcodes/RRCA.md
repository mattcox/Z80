# RRCA

Rotate `A` right.

## Overview

Rotate the contents of the `A` register right.

Bit 0 of the `A` register is moved to the carry flag and to bit 7 of `A`. The contents of the `A` register are shifted one position to the right.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0F | RRCA | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |