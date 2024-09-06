# LD (nn),DE

Store `DE` at address.

## Overview

Stores the value in the `DE` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `DE` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 53 | LD (nn),DE | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |