# ADC A,(IY+d)

Add value at `IY` plus offset and carry to `A`.

## Overview

Adds the value from the memory location pointed to by the `IY` register plus the signed offset and the carry flag to register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8E | ADC A,(IY+d) | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |