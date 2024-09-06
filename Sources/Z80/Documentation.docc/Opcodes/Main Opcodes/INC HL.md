# INC HL

Increment `HL` by one.

## Overview

Increments the value of register pair `HL` by one.

Both the `H` and `L` registers are treated as a single 16-bit value and incremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 23 | INC HL | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |