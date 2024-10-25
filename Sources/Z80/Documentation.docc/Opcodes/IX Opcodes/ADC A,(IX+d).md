# ADC A,(IX+d)

Add value at `IX` plus offset and carry to `A`.

## Overview

Adds the value from the memory location pointed to by the `IX` register plus the signed offset and the carry flag to register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8E | ADC A,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Set if there is a carry of the most significant bit. Unset otherwise. |
| Half Carry (H) | Set if there is a carry from bit 3 to bit 4 during the operation. Unset otherwise. |
| Add/Subtract (N) | Unset indicating addition. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the addition is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result of the addition is 0. Unset otherwise. |