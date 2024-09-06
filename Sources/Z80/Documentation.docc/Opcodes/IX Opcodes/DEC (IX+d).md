# DEC (IX+d)

Decrements memory at `IX` + offset by one.

## Overview

Decrements the value at the memory location specified by the sum of index register `IX` and the signed 8-bit offset by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 35 | DEC (IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |