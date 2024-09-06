# RLC (IX+d)

Rotate memory at `IX` + offset left through carry.

## Overview

Rotates the bits of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset left through the carry flag.

The most significant bit of the byte is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 06 | RLC (IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |