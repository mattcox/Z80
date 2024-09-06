# LD A,I

Copy `I` to `A`.

## Overview

Copies the value in register `I` to register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 57 | LD A,I | 9 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Exceptional |
| S | As Defined |
| Z | As Defined |