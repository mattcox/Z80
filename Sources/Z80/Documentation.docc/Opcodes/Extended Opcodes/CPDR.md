# CPDR

Repeat `CPD` until match or `BC` is zero.

## Overview

Compares a byte from the memory location pointed to by the `HL` register with the value in register `A`.

Decrements the `HL` and `BC` registers. Repeats until a match is found or the `BC` register is zero.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| B9 | CPDR | 21/16 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | Set |
| PV | Exceptional |
| S | As Defined |
| Z | As Defined |