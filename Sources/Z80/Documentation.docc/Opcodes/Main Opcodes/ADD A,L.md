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
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |