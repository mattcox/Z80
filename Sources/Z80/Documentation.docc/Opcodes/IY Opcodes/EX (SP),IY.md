# EX (SP),IY

Exchange `IY` with memory at `SP`.

## Overview

Exchanges the contents of index register `IY` with the word at the memory location pointed to by the stack pointer `SP`.

The value of `IY` is swapped with the word stored at the memory location specified by the `SP`. This operation is useful for temporarily saving and restoring the value of `IY`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| E3 | EX (SP),IY | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |