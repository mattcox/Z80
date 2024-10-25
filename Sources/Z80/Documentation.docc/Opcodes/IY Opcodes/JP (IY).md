# JP (IY)

Jump to address in `IY`.

## Overview

Jumps to the address contained in the `IY` register.

The program counter is set to the value of the `IY` register, causing the program to continue execution from this address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E9 | JP (IY) | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |