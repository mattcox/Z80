# ADD HL,DE

Adds `DE` to `HL`.

## Overview

Adds the value of the `DE` register to the `HL` register.

The `HL` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 19 | ADD HL,DE | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |