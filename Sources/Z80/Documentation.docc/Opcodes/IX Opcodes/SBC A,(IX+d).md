# SBC A,(IX+d)

Subtract value at `IX` plus offset and carry from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `IX` register plus the signed offset and the carry flag from register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9E | SBC A,(IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |