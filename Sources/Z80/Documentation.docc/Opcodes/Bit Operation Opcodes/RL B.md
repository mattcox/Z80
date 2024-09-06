# RL B

Rotate `B` left through carry.

## Overview

Rotates the value in register `B` left through the carry flag.

The most significant bit of register `B` is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of register `B`. The `B` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 10 | RL B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |