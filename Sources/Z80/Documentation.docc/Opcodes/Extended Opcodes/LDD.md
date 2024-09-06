# LDD

Load and decrement.

## Overview

Loads a byte from the memory location pointed to by the `HL` register into the memory location pointed to by the `DE` register.

Decrements the `HL` and `DE` registers, and decrements the `BC` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| A8 | LDD | 16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Reset |
| N | Reset |
| PV | Exceptional |
| S | Unaffected |
| Z | Unaffected |