# AND C

Bitwise AND `A` with `C`.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value in register `C`.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A1 | AND C | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Set |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |