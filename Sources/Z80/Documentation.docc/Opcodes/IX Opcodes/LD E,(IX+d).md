# LD E,(IX+d)

Load value at `IX` plus offset into `E`.

## Overview

Loads the value from the memory location pointed to by the `IX` register plus the signed offset into register `E`.

The `E` register is updated with the value from the memory location pointed to by the `IX` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5E | LD E,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |