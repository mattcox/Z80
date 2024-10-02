# AND (HL)

Bitwise AND `A` with value at `HL`.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value from the memory location pointed to by the `HL` register.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A6 | AND (HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Reset |
| Half Carry (H) | Set |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |