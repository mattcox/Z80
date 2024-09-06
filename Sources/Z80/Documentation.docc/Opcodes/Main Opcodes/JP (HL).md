# JP (HL)

Jump to address in `HL`.

## Overview

Jumps to the address contained in the `HL` register.

The program counter is set to the value of the `HL` register, causing the program to continue execution from this address.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E9 | JP (HL) | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |