# INC C

Increment `C` by one.

## Overview

Increments the value of register `C` by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0C | INC C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |