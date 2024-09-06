# RLC D

Rotate `D` left through carry.

## Overview

Rotates the bits of register `D` left through the carry flag.

The most significant bit of register `D` is copied to the carry flag and shifted into the least significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 02 | RLC D | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |