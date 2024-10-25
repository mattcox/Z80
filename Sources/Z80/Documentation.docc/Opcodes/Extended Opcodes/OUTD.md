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
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Set indicating a decrement. |
| Parity/Overflow (PV) | Undefined. |
| Sign (S) | Undefined. |
| Zero (Z) | Set if the value in register `B` after the operation is 0. Unset otherwise. |