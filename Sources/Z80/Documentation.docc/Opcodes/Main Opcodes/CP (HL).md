# CP (HL)

Compare `A` with memory at `HL`.

## Overview

Compares the value in the memory pointed to by register `HL` with the value in register `A`.

The comparison is performed by subtracting the value in memory from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BE | CP (HL) | 7 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |