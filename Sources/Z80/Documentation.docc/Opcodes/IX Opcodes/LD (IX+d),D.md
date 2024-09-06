# LD (IX+d),D

Store `D` at `IX` plus offset.

## Overview

Stores the value in register `D` at the memory location pointed to by the `IX` register plus the signed offset.

The memory location pointed to by the `IX` register plus the signed offset is updated with the value from register `D`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 72 | LD (IX+d),D | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |