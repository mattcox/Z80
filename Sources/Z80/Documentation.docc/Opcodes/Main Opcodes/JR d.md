# JR d

Jump relative by signed offset.

## Overview

Jumps to the address specified by the signed 8-bit offset.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 18 | JR d | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |