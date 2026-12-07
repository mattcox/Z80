# EX (SP),HL

Exchange `HL` with memory at `SP`.

## Overview

Exchanges the contents of register pair `HL` with the word at the memory location pointed to by the stack pointer `SP`.

The value of `HL` is swapped with the word stored at the memory location specified by the `SP`. This operation is useful for temporarily saving and restoring the value of `HL`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E3 | EX (SP),HL | 19 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |