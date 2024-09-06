# RES 4,(IY+d),L

Set bit 4 of value at `IY` plus offset, storing result in `L`.

## Overview

Resets bit 4 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `L`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A5 | RES 4,(IY+d),L | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |