# ADD A,(IX+d)

Adds contents of address `IX`+d to `A`.

## Overview

Adds the value pointed to by the `IX` register (offset by a signed displacement value) to the `A` register.

The `A` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 86 | ADD A,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |