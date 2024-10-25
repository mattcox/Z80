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
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |