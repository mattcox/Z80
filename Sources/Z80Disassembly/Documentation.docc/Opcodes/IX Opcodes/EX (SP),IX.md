# EX (SP),IX

Exchange `IX` with memory at `SP`.

## Overview

Exchanges the contents of index register `IX` with the word at the memory location pointed to by the stack pointer `SP`.

The value of `IX` is swapped with the word stored at the memory location specified by the `SP`. This operation is useful for temporarily saving and restoring the value of `IX`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E3 | EX (SP),IX | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | No Change. |
| Half Carry (H) | No Change. |
| Add/Subtract (N) | No Change. |
| Parity/Overflow (PV) | No Change. |
| Sign (S) | No Change. |
| Zero (Z) | No Change. |