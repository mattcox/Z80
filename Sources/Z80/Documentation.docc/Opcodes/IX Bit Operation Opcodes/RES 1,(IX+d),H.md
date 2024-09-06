# RES 1,(IX+d),H

Set bit 1 of value at `IX` plus offset, storing result in `H`.

## Overview

Resets bit 1 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `H`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8C | RES 1,(IX+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |