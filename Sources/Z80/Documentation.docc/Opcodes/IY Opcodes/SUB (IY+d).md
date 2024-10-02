# SUB (IY+d)

Subtract value at `IY` plus offset from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `IY` register plus the signed offset from register `A`.

The `A` register is updated with the result of the subtraction.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 96 | SUB (IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |