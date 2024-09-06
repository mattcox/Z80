# RST 18H

Reset and jump to 0x18.

## Overview

The program counter is pushed onto the stack, and execution is transferred to address 0x18.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| DF | RST 18H | 11 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |