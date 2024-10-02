# LDI

Load byte from `HL` to `DE`.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Increments the `HL` and `DE` registers, and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A0 | LDI | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Exceptional |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |