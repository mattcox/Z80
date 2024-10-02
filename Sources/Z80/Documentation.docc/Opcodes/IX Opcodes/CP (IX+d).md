# CP (IX+d)

Compare `A` with memory at `IX` + offset.

## Overview

Compares the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset with the value in register `A`.

The comparison is performed by subtracting the byte at `IX` + offset from `A` and setting the flags accordingly without storing the result.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| BE | CP (IX+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |