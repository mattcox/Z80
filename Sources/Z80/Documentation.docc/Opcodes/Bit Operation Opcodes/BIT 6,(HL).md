# BIT 6,(HL)

Test bit 6 of memory at `HL`.

## Overview

Tests bit 6 of the memory pointed to by register `HL`.

The bit test operation does not alter the contents of the memory pointed to by `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 76 | BIT 6,(HL) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Set |
| N | Reset |
| PV | Undefined |
| S | Undefined |
| Z | As Defined |