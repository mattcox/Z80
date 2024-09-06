# ADD A,(HL)

Adds contents of address `HL` to `A`.

## Overview

Adds the value pointed to by the `HL` register to the `A` register.

The `A` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 86 | ADD A,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |