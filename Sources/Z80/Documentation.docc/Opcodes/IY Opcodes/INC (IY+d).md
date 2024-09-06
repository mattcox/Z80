# INC (IY+d)

Increment memory at `IY` + offset by one.

## Overview

Increments the value at the memory location specified by the sum of index register `IY` and the signed 8-bit offset by one.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 34 | INC (IY+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |