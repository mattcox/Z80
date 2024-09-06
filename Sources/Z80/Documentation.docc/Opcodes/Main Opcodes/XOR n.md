# XOR n

XOR constant with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between the 8-bit constant value and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and the 8-bit constant value are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EE | XOR n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |