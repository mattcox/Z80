# ADD A,n

Adds an immediate value to `A`.

## Overview

Adds an 8-bit immediate value to the `A` register.

The `A` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C6 | ADD A,n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |