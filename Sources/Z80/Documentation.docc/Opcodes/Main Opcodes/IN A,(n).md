# IN A,(n)

Input from port into `A`.

## Overview

Reads a byte from the provided port address into register `A`.

The port address is specified by the 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DB | IN A,(n) | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset indicating no subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |