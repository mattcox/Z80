# EX AF,AF’

Exchange `AF` with `AF₁`.

## Overview

Exchanges the contents of register pair `AF` with the alternate register pair `AF₁`.

The value of register pair `AF` is swapped with the value of the alternate register pair `AF₁`. This allows quick switching between two sets of accumulator and flag registers.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 08 | EX AF,AF’ | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |