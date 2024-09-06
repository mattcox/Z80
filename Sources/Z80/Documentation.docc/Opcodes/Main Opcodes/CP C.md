# CP C

Compare `A` with `C`.

## Overview

Compares the value of register `C` with the value in register `A`.

The comparison is performed by subtracting the value of `C` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B9 | CP C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |