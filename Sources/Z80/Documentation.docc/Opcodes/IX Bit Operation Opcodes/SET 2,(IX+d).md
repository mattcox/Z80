# SET 2,(IX+d)

Set bit 2 of memory at `IX` + offset.

## Overview

Sets bit 2 of the byte at the memory location specified by the sum of index register `IX` and the signed 8-bit offset.

The operation forces bit 2 of the byte at the memory location to 1.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D6 | SET 2,(IX+d) | 23 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |