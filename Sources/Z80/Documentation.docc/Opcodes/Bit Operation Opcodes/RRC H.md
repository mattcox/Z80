# RRC H

Rotate `H` right through carry.

## Overview

Rotates the bits of register `H` right through the carry flag.

The least significant bit of register `H` is copied to the carry flag and shifted into the most significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 0C | RRC H | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |