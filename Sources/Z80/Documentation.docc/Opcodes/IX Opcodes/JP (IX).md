# JP (IX)

Jump to address in `IX`.

## Overview

Jumps to the address contained in the `IX` register.

The program counter is set to the value of the `IX` register, causing the program to continue execution from this address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E9 | JP (IX) | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |