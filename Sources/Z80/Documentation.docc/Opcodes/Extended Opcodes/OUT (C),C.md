# OUT (C),C

Output `C` to port `C`.

## Overview

Writes the value from register `C` to the port address specified by register `C`.

The port address is determined by the value in register `C`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| 49 | OUT (C),C | 12 |

## Side Effects

| Flag | Effect |
| --- | --- |
| C | Unaffected |
| H | Unaffected |
| N | Unaffected |
| PV | Unaffected |
| S | Unaffected |
| Z | Unaffected |