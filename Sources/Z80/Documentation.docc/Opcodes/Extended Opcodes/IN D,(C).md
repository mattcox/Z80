# IN D,(C)

Input from port `C` into `D`.

## Overview

Reads a byte from the port address specified by register `C` into register `D`.

The port address is determined by the value in register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 50 | IN D,(C) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Reset |
| Add/Subtract (N) | Reset |
| Parity/Overflow (PV) | Detects Parity |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |