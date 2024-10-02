# LD A,(HL)

Load value at `HL` into `A`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `A`.

The `A` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7E | LD A,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |