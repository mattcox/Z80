# ADD IX,DE

Adds `DE` to `IX`.

## Overview

Adds the value of the `DE` register to the `IX` register.

The `IX` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 19 | ADD IX,DE | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |