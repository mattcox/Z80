# SET 7,(IY+d),L

Set bit 7 of memory at `IY` + offset, storing result in `L`.

## Overview

Sets bit 7 of the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset, and stores result in register `L`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FD | SET 7,(IY+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |