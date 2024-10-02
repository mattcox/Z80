# LDD

Load and decrement.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Decrements the `HL` and `DE` registers, and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A8 | LDD | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Exceptional |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |