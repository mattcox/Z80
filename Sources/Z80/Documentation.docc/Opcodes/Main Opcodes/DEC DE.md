# DEC DE

Decrement `DE` by one.

## Overview

Decrements the value of register pair `DE` by one.

Both the `D` and `E` registers are treated as a single 16-bit value and decremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1B | DEC DE | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |