# INC BC

Increment `BC` by one.

## Overview

Increments the value of register pair `BC` by one.

Both the `B` and `C` registers are treated as a single 16-bit value and incremented.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 03 | INC BC | 6 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | Unset as increment is an addition. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |