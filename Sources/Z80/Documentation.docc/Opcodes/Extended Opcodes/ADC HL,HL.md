# ADC HL,HL

Add `HL` and carry to `HL`.

## Overview

Adds the value in register `HL` and the carry flag to register `HL`, storing the result in register `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 6A | ADC HL,HL | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | As Defined |
| Half Carry (H) | As Defined |
| Add/Subtract (N) | As Defined |
| Parity/Overflow (PV) | Detects Overflow |
| Sign (S) | As Defined |
| Zero (Z) | As Defined |