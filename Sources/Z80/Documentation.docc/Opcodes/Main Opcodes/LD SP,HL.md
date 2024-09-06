# LD SP,HL

Copy `HL` to `SP`.

## Overview

Copies the value in the `HL` register to the stack pointer register `SP`.

The stack pointer register `SP` is updated with the value from the `HL` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F9 | LD SP,HL | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |