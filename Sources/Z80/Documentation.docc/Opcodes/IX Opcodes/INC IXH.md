# INC IXH

Increment `IXH` by one.

## Overview

Increments the value of the high bits of register `IX` by one.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 24 | INC IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |