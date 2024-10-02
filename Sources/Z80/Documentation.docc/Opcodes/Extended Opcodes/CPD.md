# CPD

Compare `A` with memory at `HL`, decrement `HL` and `BC`.

## Overview

Compares a byte from the memory location pointed to by the `HL` register with the value in register `A`.

Decrements the `HL` and `BC` registers.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A9 | CPD | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | Set |
| Parity/Overflow (PV) | Exceptional |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |