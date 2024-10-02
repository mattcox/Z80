# LD H,(IX+d)

Load value at `IX` plus offset into `H`.

## Overview

Loads the value from the memory location pointed to by the `IX` register plus the signed offset into register `H`.

The `H` register is updated with the value from the memory location pointed to by the `IX` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 66 | LD H,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |