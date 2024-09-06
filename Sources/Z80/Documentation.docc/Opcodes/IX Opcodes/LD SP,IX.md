# LD SP,IX

Copy `IX` to `SP`.

## Overview

Copies the value in the `IX` register to the stack pointer register `SP`.

The stack pointer register `SP` is updated with the value from the `IX` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F9 | LD SP,IX | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |