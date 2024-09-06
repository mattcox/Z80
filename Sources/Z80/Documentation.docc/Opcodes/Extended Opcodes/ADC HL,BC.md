# ADC HL,BC

Add `BC` and carry to `HL`.

## Overview

Adds the value in register `BC` and the carry flag to register `HL`, storing the result in register `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 4A | ADC HL,BC | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |