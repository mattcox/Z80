# DEC (HL)

Decrements memory at `HL` by one.

## Overview

Decrements the value of the memory pointed to by register `HL` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 35 | DEC (HL) | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |