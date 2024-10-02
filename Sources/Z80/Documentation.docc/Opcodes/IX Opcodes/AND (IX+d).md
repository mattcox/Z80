# AND (IX+d)

Bitwise AND `A` with value at `IX` plus offset.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value from the memory location pointed to by the `IX` register plus the signed offset.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A6 | AND (IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |