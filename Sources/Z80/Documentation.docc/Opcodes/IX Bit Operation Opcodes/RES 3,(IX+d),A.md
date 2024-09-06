# RES 3,(IX+d),A

Set bit 3 of value at `IX` plus offset, storing result in `A`.

## Overview

Resets bit 3 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9F | RES 3,(IX+d),A | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |