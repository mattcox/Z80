# INC DE

Increment `DE` by one.

## Overview

Increments the value of register pair `DE` by one.

Both the `D` and `E` registers are treated as a single 16-bit value and incremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 13 | INC DE | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |