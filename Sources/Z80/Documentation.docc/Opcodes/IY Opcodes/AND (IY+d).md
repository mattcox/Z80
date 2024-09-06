# AND (IY+d)

Bitwise AND `A` with value at `IY` plus offset.

## Overview

Performs a bitwise AND operation between the value in register `A` and the value from the memory location pointed to by the `IY` register plus the signed offset.

The `A` register is updated with the result of the bitwise AND operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A6 | AND (IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Set |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |