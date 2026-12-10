# IX Opcodes

A set of processor instructions for indirect addressing using the `IX` register.

## Overview

The DD-prefixed instructions in the Z80 CPU are a set of extended instructions that occupy the memory space `0xDD00...0xDDFF`. These instructions are prefixed with the byte 0xDD and typically involve operations on the IX register, an index register used for indirect addressing.

These operations include arithmetic, logical, and data transfer functions, similar to those performed on the main registers but specifically utilizing the IX register to enhance addressing capabilities and provide more complex memory access patterns. This set of instructions allows for greater flexibility and control in manipulating memory and register values.

## Topics

- <doc:ADD-IX,BC>
- <doc:ADD-IX,DE>
- <doc:LD-IX,nn>
- <doc:LD-(nn),IX>
- <doc:INC-IX>
- <doc:INC-IXH>
- <doc:DEC-IXH>
- <doc:LD-IXH,n>
- <doc:ADD-IX,IX>
- <doc:LD-IX,(nn)>
- <doc:DEC-IX>
- <doc:INC-IXL>
- <doc:DEC-IXL>
- <doc:LD-IXL,n>
- <doc:INC-(IX+d)>
- <doc:DEC-(IX+d)>
- <doc:LD-(IX+d),n>
- <doc:ADD-IX,SP>
- <doc:LD-B,IXH>
- <doc:LD-B,IXL>
- <doc:LD-B,(IX+d)>
- <doc:LD-C,IXH>
- <doc:LD-C,IXL>
- <doc:LD-C,(IX+d)>
- <doc:LD-D,IXH>
- <doc:LD-D,IXL>
- <doc:LD-D,(IX+d)>
- <doc:LD-E,IXH>
- <doc:LD-E,IXL>
- <doc:LD-E,(IX+d)>
- <doc:LD-IXH,B>
- <doc:LD-IXH,C>
- <doc:LD-IXH,D>
- <doc:LD-IXH,E>
- <doc:LD-IXH,IXH>
- <doc:LD-IXH,IXL>
- <doc:LD-H,(IX+d)>
- <doc:LD-IXH,A>
- <doc:LD-IXL,B>
- <doc:LD-IXL,C>
- <doc:LD-IXL,D>
- <doc:LD-IXL,E>
- <doc:LD-IXL,IXH>
- <doc:LD-IXL,IXL>
- <doc:LD-L,(IX+d)>
- <doc:LD-IXL,A>
- <doc:LD-(IX+d),B>
- <doc:LD-(IX+d),C>
- <doc:LD-(IX+d),D>
- <doc:LD-(IX+d),E>
- <doc:LD-(IX+d),H>
- <doc:LD-(IX+d),L>
- <doc:LD-(IX+d),A>
- <doc:LD-A,IXH>
- <doc:LD-A,IXL>
- <doc:LD-A,(IX+d)>
- <doc:ADD-A,IXH>
- <doc:ADD-A,IXL>
- <doc:ADD-A,(IX+d)>
- <doc:ADC-A,IXH>
- <doc:ADC-A,IXL>
- <doc:ADC-A,(IX+d)>
- <doc:SUB-IXH>
- <doc:SUB-IXL>
- <doc:SUB-(IX+d)>
- <doc:SBC-A,IXH>
- <doc:SBC-A,IXL>
- <doc:SBC-A,(IX+d)>
- <doc:AND-IXH>
- <doc:AND-IXL>
- <doc:AND-(IX+d)>
- <doc:XOR-IXH>
- <doc:XOR-IXL>
- <doc:XOR-(IX+d)>
- <doc:OR-IXH>
- <doc:OR-IXL>
- <doc:OR-(IX+d)>
- <doc:CP-IXH>
- <doc:CP-IXL>
- <doc:CP-(IX+d)>
- <doc:CB-(IX-Opcodes)>
- <doc:POP-IX>
- <doc:EX-(SP),IX>
- <doc:PUSH-IX>
- <doc:JP-(IX)>
- <doc:LD-SP,IX>