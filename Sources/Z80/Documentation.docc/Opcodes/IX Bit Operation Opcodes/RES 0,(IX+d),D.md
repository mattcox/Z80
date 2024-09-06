# RES 0,(IX+d),D

Set bit 0 of value at `IX` plus offset, storing result in `D`.

## Overview

Resets bit 0 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `D`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 82 | RES 0,(IX+d),D | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |