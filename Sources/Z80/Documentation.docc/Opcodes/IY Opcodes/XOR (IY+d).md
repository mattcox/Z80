# XOR (IY+d)

XOR memory at `IY` + offset with `A`, result in `A`.

## Overview

Performs a bitwise XOR operation between the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset, and register `A`, storing the result in `A`.

Each bit of the result is set to 1 if the corresponding bits of `A` and the byte at the memory location are different, otherwise it is set to 0.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| AE | XOR (IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Reset |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |