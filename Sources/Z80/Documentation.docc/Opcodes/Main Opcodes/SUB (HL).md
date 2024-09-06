# SUB (HL)

Subtract value at `HL` from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `HL` register from register `A`.

The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | SUB (HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |