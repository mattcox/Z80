# SRL B

Shift `B` right, set MSB to 0.

## Overview

Shifts the value in register `B` right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The value in register `B` is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 38 | SRL B | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |