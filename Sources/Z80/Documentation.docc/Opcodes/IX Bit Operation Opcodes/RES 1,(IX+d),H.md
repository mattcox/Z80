# RES 1,(IX+d),H

Set bit 1 of value at `IX` plus offset, storing result in `H`.

## Overview

Resets bit 1 of the value at the memory location pointed to by the `IX` register plus the signed offset to 0, and stores result in register `H`.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8C | RES 1,(IX+d),H | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as the operation is not a subtraction. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | Set if the result is negative. Unset otherwise. |
| Zero (Z) | Set if the result is 0. Unset otherwise. |