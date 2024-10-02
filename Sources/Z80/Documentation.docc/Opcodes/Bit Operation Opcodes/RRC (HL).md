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
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |