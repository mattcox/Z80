# Opcodes

The opcodes that can be executed by the Z80 processor.

## Overview

A program is a series of instructions indicating the operations that should be executed by the processor, along with data and other variables required for execution. Each byte (or sequence of bytes) in the program maps to an opcode describing an instruction that should be performed by the processor.

During execution, bytes are read sequentially, opcodes are decoded, and the corresponding processor instruction is carried out. For example if the byte read from memory is `0x09`, this maps to the `ADD-HL,BC` opcode, which indicates that the value stored in the `BC` register should be added to the value stored in the `HL` register.

The Z80 was heavily inspired by the Intel 8080, building upon its foundation with enhanced features and improved performance. As such, all operations supported by the Intel 8080 are supported by the Z80, along with additional operations that extend its capabilities.

## Format

Opcodes are defined in multiple ways, and are either 1, 2, 3 or 4 bytes long. The first byte always indicates if more bytes should be read.

#### 1-Byte

1-byte opcodes can simply be read without any additional data, and map directly to an operation.

| Byte | Opcode      |
| ---- | ----------- |
| 0x00 | NOP         |

As an example, the `NOP` is the simplest 1-byte opcode, as it does nothing - it simply keeps the processor busy for 4 clock cycles.

#### 2-Byte

2-byte opcodes are read as two 8-bit values. The first byte indicates the base opcode, and the second byte provides either an additional opcode or data required for executing the first opcode.

| Byte      | Opcode      |
| --------- | ----------- |
| 0x0E      | LD C,n      |
| 0x30      | JR NC,e     |
| 0xCB 0xA4 | RES 4,H     |

As an example, the `LD C,n` 2-byte opcode loads an 8-bit constant/immediate value into the `C` register. The lower case `n` indicates that a 8-bit value should be read after the first byte of this opcode to get the immediate value to load into the `C` register.

In some cases, the mnemonic for the opcode may also include an `e` which indicates that an 8-bit value should be read after the initial opcode. This is mostly used to describe memory addresses for jump operations.

For the opcode `RES 4,H`, the 1-byte `0xCB` defines a prefix which determines how the next byte is interpreted. Simply put, `0xA4` on it's own will execute a `AND H` opcode, but when it follows the `0xCB` prefix, the opcode is interpreted as `RES 4,H`. Different prefixes allow different bytes to be handled in different ways extending the instruction set.

#### 3-Byte

3-byte opcodes are similar to 2-byte opcodes, but rather than a 8-bit value following the initial opcode, a 16-bit value follows the opcode.

| Byte | Opcode      |
| ---- | ----------- |
| 0x11 | LD DE,nn    |

As an example, the `LD DE,nn` 3-byte opcode loads an 16-bit constant/immediate value into the `DE` register. The lower case `nn` indicates that a 16-bit value should be read after this opcode to get the immediate value to load into the `DE` register.

#### 4-Byte

| Byte      | Opcode      |
| --------- | ----------- |
| 0xED 0x4B | LD BC,(nn)  |
| 0xFD 0x36 | LD (IY+d),n |

As an example, the `LD BC,(nn)` 4-byte opcode loads a value at a memory address into the `BC` register. The prefix `0xED` indicates that this is an extended instruction, and then the `0x4B` byte indicates which opcode in the extended instruction set this refers to. As this opcode contains `nn` suggesting it expects an 16-bit constant/immediate value, the subsequent two bytes are read for the full 4-byte opcode.

For the `LD (IY+d),n` opcode, the 1-byte instruction `0xFD` defines a prefix which determines how the next byte is interpreted. As the subsequent byte is `0x36`, it indicates the `LD (IY+d),n` opcode. The next two bytes represent a signed 8-bit displacement value, and an 8-bit immediate value. The entire opcode is 4-bytes in length.

### Key
When reading opcode mnemonics, certain symbols or values are used to indicate specific behaviours.
| Symbol | Meaning                                                       |
| ------ | ------------------------------------------------------------- |
| n      | An 8-bit value                                                |
| nn     | A 16-bit value                                                |
| e      | An 8-bit value                                                |
| (...)  | The value in the parenthesis is treated as a memory address   |
| CB     | A prefix for reading bit opcodes                              |
| ED     | A prefix for reading extended opcodes                         |
| DD     | A prefix for reading IX opcodes                               |
| FD     | A prefix for reading IY opcodes                               |
