# ADC A,IXH

Add `IXH` and carry to `A`.

## Overview

Adds the high bits of the `IX` register and the carry flag to register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8C | ADC A,IXH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |