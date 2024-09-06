# RST 10H

Reset and jump to 0x10.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x10.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D7 | RST 10H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |