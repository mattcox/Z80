# LD R,A

Copy `A` to `R`.

## Overview

Copies the value in register `A` to the memory refresh register `R`.

The memory refresh register `R` is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4F | LD R,A | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |