# RRC B

Rotate `B` right through carry.

## Overview

Rotates the bits of register `B` right through the carry flag.

The least significant bit of register `B` is copied to the carry flag and shifted into the most significant bit position.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 08 | RRC B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |