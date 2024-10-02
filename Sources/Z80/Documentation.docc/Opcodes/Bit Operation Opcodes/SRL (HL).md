# SRL (HL)

Shift value at `HL` right, set MSB to 0.

## Overview

Shifts the value at the memory location pointed to by the `HL` register right by one bit. The least significant bit is copied into the carry flag, and the most significant bit is set to 0.

The memory location pointed to by the `HL` register is updated with the result of the shift right operation.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 3E | SRL (HL) | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |