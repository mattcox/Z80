# RR A

Rotate `A` right through carry.

## Overview

Rotates the value in register `A` right through the carry flag.

The least significant bit of register `A` is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of register `A`. The `A` register is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1F | RR A | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |