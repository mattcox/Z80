# CP D

Compare `A` with `D`.

## Overview

Compares the value of register `D` with the value in register `A`.

The comparison is performed by subtracting the value of `D` from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BA | CP D | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |