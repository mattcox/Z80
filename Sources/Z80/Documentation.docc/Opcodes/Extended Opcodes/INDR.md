# INDR

Repeat `IND` until `B` is zero.

## Overview

Reads a byte from the port address specified by register `C` into the memory location pointed to by the `HL` register.

Decrements the `HL` and `B` registers. Repeats until the `B` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BA | INDR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Undefined |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | Set |