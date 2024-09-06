# ADD A,L

Adds `L` to `A`.

## Overview

Adds the value of the `L` register to the `A` register.

The `A` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 85 | ADD A,L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |