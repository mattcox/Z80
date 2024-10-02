# SBC A,(IY+d)

Subtract value at `IY` plus offset and carry from `A`.

## Overview

Subtracts the value from the memory location pointed to by the `IY` register plus the signed offset and the carry flag from register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 9E | SBC A,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |