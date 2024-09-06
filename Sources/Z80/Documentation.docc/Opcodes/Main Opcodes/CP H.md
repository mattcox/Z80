# CP H

Compare `A` with `H`.

## Overview

Compares the value of register `H` with the value in register `A`.

The comparison is performed by subtracting the value of `H` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BC | CP H | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |