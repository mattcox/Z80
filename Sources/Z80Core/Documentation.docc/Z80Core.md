# ``Z80Core``

A Zilog Z80 for any machine, accurate to the T-state, with no dependencies.

## Overview

``Z80CPU`` is a struct of registers that executes instructions against a
``Z80Bus`` your machine provides. Every memory, I/O and internal cycle
happens at the T-state the real chip performs it, so a machine can apply
memory contention, wait states and raster effects exactly.

It passes zexdoc, zexall and every case of the Fuse emulator's test suite,
including the timing of each bus access and the hidden MEMPTR register.
It builds in Embedded Swift.

## Topics

### Essentials

- <doc:WiringAZ80IntoAMachine>
- ``Z80CPU``
- ``Z80Bus``
