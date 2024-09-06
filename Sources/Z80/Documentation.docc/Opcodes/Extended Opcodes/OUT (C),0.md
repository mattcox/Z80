# OUT (C),0

Output 0x00 to port `C`.

## Overview

Writes 0x00 to the port address specified by register `C`.

The port address is determined by the value in register `C`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 71 | OUT (C),0 | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |