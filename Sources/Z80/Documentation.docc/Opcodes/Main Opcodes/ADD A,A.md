# ADD A,A

Adds `A` to `A`.

## Overview

Adds the value of the `A` register to the `A` register.

As the source and destination of the addition are the same, this effectively doubles the value in the `A` register. The `A` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 87 | ADD A,A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |