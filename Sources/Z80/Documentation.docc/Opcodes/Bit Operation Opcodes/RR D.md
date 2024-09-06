# RR D

Rotate `D` right through carry.

## Overview

Rotates the value in register `D` right through the carry flag.

The least significant bit of register `D` is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of register `D`. The `D` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1A | RR D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |