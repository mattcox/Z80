# LD SP,HL

Copy `HL` to `SP`.

## Overview

Copies the value in the `HL` register to the stack pointer register `SP`.

The stack pointer register `SP` is updated with the value from the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F9 | LD SP,HL | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |