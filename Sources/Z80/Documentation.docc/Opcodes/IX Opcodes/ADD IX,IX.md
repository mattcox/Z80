# ADD IX,IX

Adds `IX` to `IX`.

## Overview

Adds the value of the `IX` register to the `IX` register.

As the source and destination of the addition are the same, this effectively doubles the value in the `IX` register. The `IX` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 29 | ADD IX,IX | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |