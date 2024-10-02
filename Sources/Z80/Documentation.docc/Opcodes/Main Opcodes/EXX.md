# EXX

Exchange `BC`, `DE`, `HL` with `BC₁`, `DE₁`, `HL'`.

## Overview

Exchange the contents of register pairs `BC`, `DE`, and `HL` with the contents of their alternate registers `BC₁`, `DE₁`, and `HL₁`.

| Bytes | Mnemonic | Cycles |
| --- | --- | --- |
| D9 | EXX | 4 |

## Side Effects

| Flag | Effect |
| --- | --- |
| Carry (C) | Unaffected |
| Half Carry (H) | Unaffected |
| Add/Subtract (N) | Unaffected |
| Parity/Overflow (PV) | Unaffected |
| Sign (S) | Unaffected |
| Zero (Z) | Unaffected |