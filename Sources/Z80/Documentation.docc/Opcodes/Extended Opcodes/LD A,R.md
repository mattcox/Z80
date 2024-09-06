# LD A,R

Copy `R` to `A`.

## Overview

Copies the value in register `R` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5F | LD A,R | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Exceptional |
| S | As Defined |
| Z | As Defined |