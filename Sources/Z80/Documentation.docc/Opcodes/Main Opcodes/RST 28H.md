# RST 28H

Reset and jump to 0x28.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x28.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EF | RST 28H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |