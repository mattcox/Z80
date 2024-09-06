# IN H,(C)

Input from port `C` into `H`.

## Overview

Reads a byte from the port address specified by register `C` into register `H`.

The port address is determined by the value in register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 60 | IN H,(C) | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Detects Parity |
| S | As Defined |
| Z | As Defined |