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
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |