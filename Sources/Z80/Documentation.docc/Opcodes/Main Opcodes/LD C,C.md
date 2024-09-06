# LD C,C

Copy `C` to `C`.

## Overview

Copies the value in register `C` to register `C`.

This operation effectively does nothing as it copies the value of register `C` to itself.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 49 | LD C,C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |