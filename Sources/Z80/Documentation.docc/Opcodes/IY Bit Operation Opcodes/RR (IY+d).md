# RR (IY+d)

Rotate value at `IY` plus offset right through carry.

## Overview

Rotates the value at the memory location pointed to by the `IY` register plus the signed offset right through the carry flag.

The least significant bit of the value at the memory location pointed to by the `IY` register plus the signed offset is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of the value. The memory location is updated with the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 1E | RR (IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |