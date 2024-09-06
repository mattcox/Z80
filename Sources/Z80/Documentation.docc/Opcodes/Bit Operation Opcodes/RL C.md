# RL C

Rotate `C` left through carry.

## Overview

Rotates the value in register `C` left through the carry flag.

The most significant bit of register `C` is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of register `C`. The `C` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 11 | RL C | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |