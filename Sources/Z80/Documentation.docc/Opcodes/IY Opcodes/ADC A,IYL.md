# ADC A,IYL

Add `IYL` and carry to `A`.

## Overview

Adds the low bits of the `IY` register and the carry flag to register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8D | ADC A,IYL | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |