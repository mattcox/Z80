# JR Z,d

Jump relative by signed offset if zero.

## Overview

Jumps to the address specified by the signed 8-bit offset if the zero flag is set.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 28 | JR Z,d | 12/7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |