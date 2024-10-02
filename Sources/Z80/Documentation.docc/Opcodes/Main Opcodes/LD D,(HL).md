# LD D,(HL)

Load value at `HL` into `D`.

## Overview

Loads the value from the memory location pointed to by the `HL` register into register `D`.

The `D` register is updated with the value from the memory location pointed to by the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 56 | LD D,(HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |