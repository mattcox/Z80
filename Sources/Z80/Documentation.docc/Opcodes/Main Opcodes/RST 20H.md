# RST 20H

Reset and jump to 0x20.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x20.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E7 | RST 20H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |