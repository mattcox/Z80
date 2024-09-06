# OR n

Bitwise OR `A` with constant.

## Overview

Performs a bitwise OR operation between the value in register `A` and the provided 8-bit constant value.

The `A` register is updated with the result of the bitwise OR operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F6 | OR n | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |