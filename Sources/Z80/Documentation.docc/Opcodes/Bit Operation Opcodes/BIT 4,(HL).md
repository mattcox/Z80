# BIT 4,(HL)

Test bit 4 of memory at `HL`.

## Overview

Tests bit 4 of the memory pointed to by register `HL`.

The bit test operation does not alter the contents of the memory pointed to by `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 66 | BIT 4,(HL) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Set |
| N | Reset |
| PV | Undefined |
| S | Undefined |
| Z | As Defined |