# OUT (C),C

Output `C` to port `C`.

## Overview

Writes the value from register `C` to the port address specified by register `C`.

The port address is determined by the value in register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 49 | OUT (C),C | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |