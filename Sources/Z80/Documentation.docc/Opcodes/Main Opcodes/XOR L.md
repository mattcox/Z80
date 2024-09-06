# XOR L

XOR `L` with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between register `L` and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and `L` are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AD | XOR L | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |