# SET 3,(HL)

Set bit 3 of memory at `HL`.

## Overview

Sets bit 3 of the byte at the memory location pointed to by the `HL` register.

The operation forces bit 3 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DE | SET 3,(HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |