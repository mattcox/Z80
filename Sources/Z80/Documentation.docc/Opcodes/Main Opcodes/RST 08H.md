# RST 08H

Reset and jump to 0x08.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x08.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| CF | RST 08H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |