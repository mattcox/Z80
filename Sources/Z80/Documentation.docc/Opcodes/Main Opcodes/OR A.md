# OR A

Bitwise OR `A` with `A`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the value in register `A`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B7 | OR A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |