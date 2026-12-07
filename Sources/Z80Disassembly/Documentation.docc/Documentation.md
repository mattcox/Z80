# ``Z80Disassembly``

Turns Z80 machine code back into assembly, with a reference for every opcode.

## Overview

The decoder reads one instruction at a time from up to four bytes, including prefixes, displacement and operands, into an enum with a case for every opcode the Z80 has, documented ones and undocumented ones alike. Each case knows its bytes, its size and its assembly text.

The enums and the reference below are generated from a JSON description of the instruction set by `Z80OpcodeParser`. The CPU itself is in `Z80Core`, which doesn't depend on this module.

## Topics

### Disassembling
- ``Program``
- ``ProgramError``

### Opcodes
- <doc:Opcodes>
- <doc:Main-Opcodes>
- <doc:Bit-Operation-Opcodes>
- <doc:Extended-Opcodes>
- <doc:IX-Opcodes>
- <doc:IX-Bit-Operation-Opcodes>
- <doc:IY-Opcodes>
- <doc:IY-Bit-Operation-Opcodes>
