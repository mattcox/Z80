# LD I,A

Load `A` into `I`.

## Overview

Loads the value in register `A` into the interrupt vector register `I`.

The `I` register is updated with the value from register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 47 | LD I,A | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |