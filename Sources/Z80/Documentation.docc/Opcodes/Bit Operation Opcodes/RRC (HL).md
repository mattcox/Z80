# RRC (HL)

Rotate memory at `HL` right through carry.

## Overview

Rotates the bits of the memory pointed to by register `HL` right through the carry flag.

The least significant bit of the memory is copied to the carry flag and shifted into the most significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0E | RRC (HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |