# ADC A,A

Add `A` and carry to `A`.

## Overview

Adds the value in register `A` and the carry flag to register `A`, storing the result in register `A`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 8F | ADC A,A | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Detects Overflow |
| S | As Defined |
| Z | As Defined |