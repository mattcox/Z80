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
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |