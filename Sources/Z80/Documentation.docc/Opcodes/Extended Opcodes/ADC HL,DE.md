# ADC HL,DE

Add `DE` and carry to `HL`.

## Overview

Adds the value in register `DE` and the carry flag to register `HL`, storing the result in register `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 5A | ADC HL,DE | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |