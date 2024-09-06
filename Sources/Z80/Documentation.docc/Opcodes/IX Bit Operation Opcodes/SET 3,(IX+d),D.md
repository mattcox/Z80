# SET 3,(IX+d),D

Set bit 3 of memory at `IX` + offset, storing result in `D`.

## Overview

Sets bit 3 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset, and stores result in register `D`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DA | SET 3,(IX+d),D | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |