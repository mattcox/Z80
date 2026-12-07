# OTIR

Output byte, increment `HL`, decrement `B`, repeat until `B` is zero.

## Overview

Output a byte from the memory location pointed to by `HL` to the port address in the `C` register, then increment the `HL` register, and decrement the `B` register.

Repeats the operation until the `B` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B3 | OTIR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | Unset. |
| Add/Subtract (N) | Set. |
| Parity/Overflow (PV) | Set if the result in register `B` is 0 after decrement. Unset otherwise. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |