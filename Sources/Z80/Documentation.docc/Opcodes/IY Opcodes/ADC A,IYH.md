# ADC A,IYH

Add `IYH` and carry to `A`.

## Overview

Adds the high bits of the `IY` register and the carry flag to register `A`, storing the result in register `A`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8C | ADC A,IYH | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |