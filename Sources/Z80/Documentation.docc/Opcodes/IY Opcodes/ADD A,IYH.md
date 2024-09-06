# ADD A,IYH

Adds `IYH` to `A`.

## Overview

Adds the value in the high bits of the `IY` register to the `A` register.

The `A` register is updated with the result of the addition.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 84 | ADD A,IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |