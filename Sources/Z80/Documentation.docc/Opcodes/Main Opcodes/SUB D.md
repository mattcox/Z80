# SUB D

Subtracts `D` from `A`.

## Overview

Subtracts the value of the `D` register from the `A` register.

The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 92 | SUB D | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |