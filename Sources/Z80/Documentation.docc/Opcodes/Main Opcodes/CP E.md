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
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |