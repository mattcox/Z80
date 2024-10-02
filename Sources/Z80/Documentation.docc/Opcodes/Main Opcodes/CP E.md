# CP E

Compare `A` with `E`.

## Overview

Compares the value of register `E` with the value in register `A`.

The comparison is performed by subtracting the value of `E` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BB | CP E | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |