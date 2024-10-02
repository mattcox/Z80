# CP n

Compare `A` with an 8-bit immediate value.

## Overview

Compares the value of an 8-bit immediate with the value in register `A`.

The comparison is performed by subtracting the immediate value from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| FE | CP n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |