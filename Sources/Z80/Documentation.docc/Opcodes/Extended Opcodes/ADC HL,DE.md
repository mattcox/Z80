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
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |