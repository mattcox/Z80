# OUT (n),A

Output `A` to port.

## Overview

Writes the value from register `A` to the provided port address.

The port address is specified by the 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D3 | OUT (n),A | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |