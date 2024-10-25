# LD IXL,n

Load constant into `IXL`.

## Overview

Loads the provided 8-bit constant value into the low bits of the `IX` register.

The low bits of the `IX` register is updated with the provided 8-bit constant value.

This is an undocumented instruction and is not necessarily part of the official Z80 instruction set.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 2E | LD IXL,n | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |