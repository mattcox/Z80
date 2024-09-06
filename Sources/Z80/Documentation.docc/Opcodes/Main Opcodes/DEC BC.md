# DEC BC

Decrement `BC` by one.

## Overview

Decrements the value of register pair `BC` by one.

Both the `B` and `C` registers are treated as a single 16-bit value and decremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0B | DEC BC | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |