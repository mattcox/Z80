# CP (HL)

Compare `A` with memory at `HL`.

## Overview

Compares the value in the memory pointed to by register `HL` with the value in register `A`.

The comparison is performed by subtracting the value in memory from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BE | CP (HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |