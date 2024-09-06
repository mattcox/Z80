# OR E

Bitwise OR `A` with `E`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the value in register `E`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B3 | OR E | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |