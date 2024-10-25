# IN D,(C)

Input from port `C` into `D`.

## Overview

Reads a byte from the port address specified by register `C` into register `D`.

The port address is determined by the value in register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 50 | IN D,(C) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset indicating no subtraction. |
| Parity/Overflow (PV) | Set or unset based on the parity (even or odd number of bits set) of the result. |
| Sign (S) | Set if the result is negative (the most significant bit is 1). Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |