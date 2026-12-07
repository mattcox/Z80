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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as increment is an addition. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |