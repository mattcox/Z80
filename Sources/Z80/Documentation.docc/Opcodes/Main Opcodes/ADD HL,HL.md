# ADD HL,HL

Adds `HL` to `HL`.

## Overview

Adds the value of the `HL` register to the `HL` register.

As the source and destination of the addition are the same, this effectively doubles the value in the `HL` register. The `HL` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 29 | ADD HL,HL | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |