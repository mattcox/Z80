# RLC (HL)

Rotate memory at `HL` left through carry.

## Overview

Rotates the bits of the memory pointed to by register `HL` left through the carry flag.

The most significant bit of the memory is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 06 | RLC (HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |