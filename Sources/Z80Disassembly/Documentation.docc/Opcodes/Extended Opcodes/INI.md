# INI

Input from port `C`, store in `HL`, increment `HL` and decrement `B`.

## Overview

Reads a byte from the port address specified by register `C` into the memory location pointed to by the `HL` register.

Increments the `HL` register and decrements the `B` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A2 | INI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Set indicating a subtraction. |
| Parity/Overflow (PV) | Set if the result in register `B` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |