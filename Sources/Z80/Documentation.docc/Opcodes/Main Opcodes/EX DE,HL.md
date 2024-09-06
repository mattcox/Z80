# EX DE,HL

Exchange `DE` with `HL`.

## Overview

Exchanges the contents of register pair `DE` with register pair `HL`.

The value of register pair `DE` is swapped with the value of register pair `HL`. This operation is useful for operations that need to alternate between these two register pairs.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| EB | EX DE,HL | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |