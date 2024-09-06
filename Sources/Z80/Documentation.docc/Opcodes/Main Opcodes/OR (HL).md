# OR (HL)

Bitwise OR `A` with value at `HL`.

## Overview

Performs a bitwise OR operation between the value in register `A` and the value from the memory location pointed to by the `HL` register.

The `A` register is updated with the result of the bitwise OR operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B6 | OR (HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |