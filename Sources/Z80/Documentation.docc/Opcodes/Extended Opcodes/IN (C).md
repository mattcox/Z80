# IN (C)

Input from port `C` into `A`.

## Overview

Reads a byte from the port address specified by register `C` into the accumulator (`A`).

The port address is determined by the value in register `C`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 70 | IN (C) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |