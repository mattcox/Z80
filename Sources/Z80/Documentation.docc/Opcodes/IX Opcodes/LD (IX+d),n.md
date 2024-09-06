# LD (IX+d),n

Store constant at `IX` plus offset.

## Overview

Stores the provided 8-bit constant value at the memory location pointed to by the `IX` register plus the signed offset.

The memory location pointed to by the `IX` register plus the signed offset is updated with the provided 8-bit constant value.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 36 | LD (IX+d),n | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |