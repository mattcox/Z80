# RR (IX+d),B

Rotate value at `IX` plus offset right through carry, storing in `B`.

## Overview

Rotates the value at the memory location pointed to by the `IX` register plus the signed offset right through the carry flag, storing the result in the `B` register.

The least significant bit of the value at the memory location pointed to by the `IX` register plus the signed offset is moved into the carry flag, and the previous carry flag value is placed into the most significant bit of the value. The memory location is updated with the result.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 18 | RR (IX+d),B | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |