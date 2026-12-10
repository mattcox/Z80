# IY Opcodes

A set of processor instructions for indirect addressing using the `IY` register.

## Overview

The FD-prefixed instructions in the Z80 CPU are a set of extended instructions that occupy the memory space `0xFD00...0xFDFF`. These instructions are prefixed with the byte 0xFD and typically involve operations on the IY register, an index register used for indirect addressing.

These operations include arithmetic, logical, and data transfer functions, similar to those performed on the main registers but specifically utilizing the IY register to enhance addressing capabilities and provide more complex memory access patterns. This set of instructions allows for greater flexibility and control in manipulating memory and register values.

## Topics

- <doc:ADD-IY,BC>
- <doc:ADD-IY,DE>
- <doc:LD-IY,nn>
- <doc:LD-(nn),IY>
- <doc:INC-IY>
- <doc:INC-IYH>
- <doc:DEC-IYH>
- <doc:LD-IYH,n>
- <doc:ADD-IY,IY>
- <doc:LD-IY,(nn)>
- <doc:DEC-IY>
- <doc:INC-IYL>
- <doc:DEC-IYL>
- <doc:LD-IYL,n>
- <doc:INC-(IY+d)>
- <doc:DEC-(IY+d)>
- <doc:LD-(IY+d),n>
- <doc:ADD-IY,SP>
- <doc:LD-B,IYH>
- <doc:LD-B,IYL>
- <doc:LD-B,(IY+d)>
- <doc:LD-C,IYH>
- <doc:LD-C,IYL>
- <doc:LD-C,(IY+d)>
- <doc:LD-D,IYH>
- <doc:LD-D,IYL>
- <doc:LD-D,(IY+d)>
- <doc:LD-E,IYH>
- <doc:LD-E,IYL>
- <doc:LD-E,(IY+d)>
- <doc:LD-IYH,B>
- <doc:LD-IYH,C>
- <doc:LD-IYH,D>
- <doc:LD-IYH,E>
- <doc:LD-IYH,IYH>
- <doc:LD-IYH,IYL>
- <doc:LD-H,(IY+d)>
- <doc:LD-IYH,A>
- <doc:LD-IYL,B>
- <doc:LD-IYL,C>
- <doc:LD-IYL,D>
- <doc:LD-IYL,E>
- <doc:LD-IYL,IYH>
- <doc:LD-IYL,IYL>
- <doc:LD-L,(IY+d)>
- <doc:LD-IYL,A>
- <doc:LD-(IY+d),B>
- <doc:LD-(IY+d),C>
- <doc:LD-(IY+d),D>
- <doc:LD-(IY+d),E>
- <doc:LD-(IY+d),H>
- <doc:LD-(IY+d),L>
- <doc:LD-(IY+d),A>
- <doc:LD-A,IYH>
- <doc:LD-A,IYL>
- <doc:LD-A,(IY+d)>
- <doc:ADD-A,IYH>
- <doc:ADD-A,IYL>
- <doc:ADD-A,(IY+d)>
- <doc:ADC-A,IYH>
- <doc:ADC-A,IYL>
- <doc:ADC-A,(IY+d)>
- <doc:SUB-IYH>
- <doc:SUB-IYL>
- <doc:SUB-(IY+d)>
- <doc:SBC-A,IYH>
- <doc:SBC-A,IYL>
- <doc:SBC-A,(IY+d)>
- <doc:AND-IYH>
- <doc:AND-IYL>
- <doc:AND-(IY+d)>
- <doc:XOR-IYH>
- <doc:XOR-IYL>
- <doc:XOR-(IY+d)>
- <doc:OR-IYH>
- <doc:OR-IYL>
- <doc:OR-(IY+d)>
- <doc:CP-IYH>
- <doc:CP-IYL>
- <doc:CP-(IY+d)>
- <doc:CB-(IY-Opcodes)>
- <doc:POP-IY>
- <doc:EX-(SP),IY>
- <doc:PUSH-IY>
- <doc:JP-(IY)>
- <doc:LD-SP,IY>