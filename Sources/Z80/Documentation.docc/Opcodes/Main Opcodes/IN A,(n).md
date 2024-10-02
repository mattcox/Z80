# IN A,(n)

Input from port into `A`.

## Overview

Reads a byte from the provided port address into register `A`.

The port address is specified by the 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DB | IN A,(n) | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |