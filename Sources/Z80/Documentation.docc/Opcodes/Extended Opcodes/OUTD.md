# OUTD

Output byte, decrement `HL` and `B`.

## Overview

Output a byte from the memory location pointed to by `HL` to the port address in the `C` register, then decrement the `HL` and `B` registers.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AB | OUTD | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Undefined |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Undefined |
| Sign (S) | Undefined |
| Zero (Z) | Exceptional |