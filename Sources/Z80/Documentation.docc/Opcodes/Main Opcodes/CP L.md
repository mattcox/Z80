# CP L

Compare `A` with `L`.

## Overview

Compares the value of register `L` with the value in register `A`.

The comparison is performed by subtracting the value of `L` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BD | CP L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |