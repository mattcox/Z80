# ADD IY,IY

Adds `IY` to `IY`.

## Overview

Adds the value of the `IY` register to the `IY` register.

As the source and destination of the addition are the same, this effectively doubles the value in the `IY` register. The `IY` register is updated with the result of the addition.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 29 | ADD IY,IY | 15 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | As Defined |
| H | As Defined |
| N | As Defined |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |