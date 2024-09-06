# LD A,(IX+d)

Load value at `IX` plus offset into `A`.

## Overview

Loads the value from the memory location pointed to by the `IX` register plus the signed offset into register `A`.

The `A` register is updated with the value from the memory location pointed to by the `IX` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 7E | LD A,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |