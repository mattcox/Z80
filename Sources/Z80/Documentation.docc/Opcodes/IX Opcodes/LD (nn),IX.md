# LD (nn),IX

Store `IX` at address.

## Overview

Stores the value in the `IX` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `IX` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 22 | LD (nn),IX | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |