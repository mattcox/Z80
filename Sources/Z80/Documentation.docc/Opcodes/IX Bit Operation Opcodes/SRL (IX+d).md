# SRL (IX+d)

Shift value at `IX` plus offset right, set MSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `IX` register plus the signed offset right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The memory location pointed to by the `IX` register plus the signed offset is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3E | SRL (IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |