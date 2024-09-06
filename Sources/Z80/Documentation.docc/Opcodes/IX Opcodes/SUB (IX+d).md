# SUB (IX+d)

Subtract value at `IX` plus offset from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `IX` register plus the signed offset from register `A`.

The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | SUB (IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |