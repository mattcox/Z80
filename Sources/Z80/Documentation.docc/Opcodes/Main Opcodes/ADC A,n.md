# ADC A,n

Add constant and carry to `A`.

## Overview

Adds an 8-bit constant value and the carry flag to register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CE | ADC A,n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a carry from bit 3 to bit 4 during the operation. Unset otherwise. |
| Add/Subtract (N) | Unset indicating addition. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the addition is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the addition is 0. Unset otherwise. |