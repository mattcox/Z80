# CP (IY+d)

Compare `A` with memory at `IY` + offset.

## Overview

Compares the byte at the memory location specified by the sum of index register `IY` and the signed 8-bit offset with the value in register `A`.

The comparison is performed by subtracting the byte at `IY` + offset from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BE | CP (IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |