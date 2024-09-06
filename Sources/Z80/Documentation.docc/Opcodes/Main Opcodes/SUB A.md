# SUB A

Subtracts `A` from `A`.

## Overview

Subtracts the value of the `A` register from the `A` register.

As the source and destination of the subtraction are the same, the result is always zero. The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 97 | SUB A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |