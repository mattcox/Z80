# LD (HL),n

Store constant at `HL`.

## Overview

Stores the provided 8-bit constant value at the memory location pointed to by the `HL` register.

The memory location pointed to by the `HL` register is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 36 | LD (HL),n | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |