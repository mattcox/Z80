# AND L

Bitwise AND `A` with `L`.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value in register `L`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A5 | AND L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |