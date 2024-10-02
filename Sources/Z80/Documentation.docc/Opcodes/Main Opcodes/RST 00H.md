# RST 00H

Reset and jump to 0x00.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x00.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| C7 | RST 00H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |