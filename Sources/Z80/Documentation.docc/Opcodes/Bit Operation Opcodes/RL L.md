# RL L

Rotate `L` left through carry.

## Overview

Rotates the value in register `L` left through the carry flag.

The most significant bit of register `L` is moved into the carry flag, and the previous carry flag value is placed into the least significant bit of register `L`. The `L` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 15 | RL L | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |