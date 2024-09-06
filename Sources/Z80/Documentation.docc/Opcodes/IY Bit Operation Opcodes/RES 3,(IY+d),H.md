# RES 3,(IY+d),H

Set bit 3 of value at `IY` plus offset, storing result in `H`.

## Overview

Resets bit 3 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `H`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9C | RES 3,(IY+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |