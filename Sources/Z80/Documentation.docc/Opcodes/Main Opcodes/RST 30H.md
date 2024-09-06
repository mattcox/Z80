# RST 30H

Reset and jump to 0x30.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x30.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| F7 | RST 30H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |