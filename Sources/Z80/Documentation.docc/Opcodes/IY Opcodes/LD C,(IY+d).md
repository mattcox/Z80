# LD C,(IY+d)

Load value at `IY` plus offset into `C`.

## Overview

Loads the value from the memory location pointed to by the `IY` register plus the signed offset into register `C`.

The `C` register is updated with the value from the memory location pointed to by the `IY` register plus the signed offset.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4E | LD C,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |