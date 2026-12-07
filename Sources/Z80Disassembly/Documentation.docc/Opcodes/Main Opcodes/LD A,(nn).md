# LD A,(nn)

Load value at address into `A`.

## Overview

Loads the value from the provided 16-bit address into the `A` register.

The `A` register is updated with the value from the memory location pointed to by the provided 16-bit address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3A | LD A,(nn) | 13 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result of the load is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the value loaded into the register is 0. Unset otherwise. |