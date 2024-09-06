# LD SP,IY

Copy `IY` to `SP`.

## Overview

Copies the value in the `IY` register to the stack pointer register `SP`.

The stack pointer register `SP` is updated with the value from the `IY` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F9 | LD SP,IY | 10 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |