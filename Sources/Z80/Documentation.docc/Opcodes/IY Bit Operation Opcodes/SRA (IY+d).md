# SRA (IY+d)

Shift value at `IY` plus offset right, retain MSB.

## Overview

Shifts the value at the memory location pointed to by the `IY` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit remains unchanged.

The memory location pointed to by the `IY` register plus the signed offset is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2E | SRA (IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |