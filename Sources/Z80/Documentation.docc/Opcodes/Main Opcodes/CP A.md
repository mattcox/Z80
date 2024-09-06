# CP A

Compare `A` with `A`.

## Overview

Compares the value of register `A` with the value in register `A`.

The comparison is performed by subtracting the value of `A` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BF | CP A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |