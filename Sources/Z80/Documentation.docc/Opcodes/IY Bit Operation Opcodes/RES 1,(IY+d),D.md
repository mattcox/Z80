# RES 1,(IY+d),D

Set bit 1 of value at `IY` plus offset, storing result in `D`.

## Overview

Resets bit 1 of the value at the memory location pointed to by the `IY` register plus the signed offset to 0, and stores result in register `D`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8A | RES 1,(IY+d),D | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |