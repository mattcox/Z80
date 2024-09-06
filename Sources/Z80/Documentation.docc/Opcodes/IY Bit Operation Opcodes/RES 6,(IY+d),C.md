# RES 6,(IY+d),C

Set bit 6 of value at `IY` plus offset, storing result in `C`.

## Overview

Resets bit 6 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `C`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B1 | RES 6,(IY+d),C | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |