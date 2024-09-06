# LDIR

Repeat `LDI` until `BC` is zero.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Increments the `HL` and `DE` registers, and decrements the `BC` register. Repeats until the `BC` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B0 | LDIR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Reset |
| S | Unaffected |
| Z | Unaffected |