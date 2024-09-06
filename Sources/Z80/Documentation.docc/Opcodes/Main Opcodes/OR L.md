# OR L

Bitwise OR `A` with `L`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the value in register `L`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B5 | OR L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |