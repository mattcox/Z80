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
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |