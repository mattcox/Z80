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
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Set indicating a subtraction. |
| Parity/Overflow (PV) | Set if the result in register `B` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |