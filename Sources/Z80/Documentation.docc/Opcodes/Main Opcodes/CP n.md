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
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |