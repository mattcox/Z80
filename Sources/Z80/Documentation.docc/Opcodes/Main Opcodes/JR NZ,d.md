# JR NZ,d

Jump relative by signed offset if not zero.

## Overview

Jumps to the address specified by the signed 8-bit offset if the zero flag is not set.

The signed 8-bit offset is added to the program counter, effectively creating a relative jump.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 20 | JR NZ,d | 12/7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |