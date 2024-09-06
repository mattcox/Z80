# DEC HL

Decrement `HL` by one.

## Overview

Decrements the value of register pair `HL` by one.

Both the `H` and `L` registers are treated as a single 16-bit value and decremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2B | DEC HL | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |