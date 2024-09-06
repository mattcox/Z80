# NEG

Negate `A`.

## Overview

The contents of the `A` register are replaced by their two's complement.

This effectively negates the value in the `A` register.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 44, 4C, 54, 5C, 64, 6C, 74, 7C | NEG | 8 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |