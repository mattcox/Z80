# CCF

Complement carry flag

## Overview

Toggles the carry flag.

If the carry flag is set, it is cleared. If it is cleared, it is set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3F | CCF | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Exceptional |
| H | Exceptional |
| N | Reset |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |