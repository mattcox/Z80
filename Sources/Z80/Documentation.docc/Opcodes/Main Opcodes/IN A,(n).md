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
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |