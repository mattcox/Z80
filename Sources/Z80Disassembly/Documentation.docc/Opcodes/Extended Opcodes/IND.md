# IND

Input from port `C`, store in `HL`, decrement `HL` and `B`.

## Overview

Reads a byte from the port address specified by register `C` into the memory location pointed to by the `HL` register.

Decrements the `HL` and `B` registers.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AA | IND | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Set indicating a subtraction. |
| Parity/Overflow (PV) | Set if the result in register `B` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |