# LD (nn),SP

Store `SP` at address.

## Overview

Stores the value in the `SP` register at the memory location pointed to by the provided 16-bit address.

The memory location pointed to by the provided 16-bit address is updated with the value from the `SP` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 73 | LD (nn),SP | 20 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |