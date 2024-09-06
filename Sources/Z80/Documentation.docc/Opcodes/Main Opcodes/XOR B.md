# XOR B

XOR `B` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `B` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `B` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A8 | XOR B | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |