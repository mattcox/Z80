# CP B

Compare `A` with `B`.

## Overview

Compares the value of register `B` with the value in register `A`.

The comparison is performed by subtracting the value of `B` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B8 | CP B | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |