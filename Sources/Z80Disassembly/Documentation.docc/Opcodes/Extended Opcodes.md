# Extended Opcodes

A set of extended processor instructions for performing less common operations.

## Overview

This is a set of extended instructions that occupy the memory space 0xED00...0xEDFF. They are executed with the ED prefix byte and perform specialized operations that are less commonly used in most programs.

These instructions include block transfer, search operations, input/output operations, and additional arithmetic and control functions that extend the capabilities of the Z80 processor beyond the basic instruction set.

## Topics

- <doc:IN-B,(C)>
- <doc:OUT-(C),B>
- <doc:SBC-HL,BC>
- <doc:LD-(nn),BC>
- <doc:NEG>
- <doc:RETN>
- <doc:IM-0>
- <doc:LD-I,A>
- <doc:IN-C,(C)>
- <doc:OUT-(C),C>
- <doc:ADC-HL,BC>
- <doc:LD-BC,(nn)>
- <doc:RETI>
- <doc:LD-R,A>
- <doc:IN-D,(C)>
- <doc:OUT-(C),D>
- <doc:SBC-HL,DE>
- <doc:LD-(nn),DE>
- <doc:IM-1>
- <doc:LD-A,I>
- <doc:IN-E,(C)>
- <doc:OUT-(C),E>
- <doc:ADC-HL,DE>
- <doc:LD-DE,(nn)>
- <doc:IM-2>
- <doc:LD-A,R>
- <doc:IN-H,(C)>
- <doc:OUT-(C),H>
- <doc:SBC-HL,HL>
- <doc:LD-(nn),HL-(Extended-Opcodes)>
- <doc:RRD>
- <doc:IN-L,(C)>
- <doc:OUT-(C),L>
- <doc:ADC-HL,HL>
- <doc:LD-HL,(nn)-(Extended-Opcodes)>
- <doc:RLD>
- <doc:IN-(C)>
- <doc:OUT-(C),0>
- <doc:SBC-HL,SP>
- <doc:LD-(nn),SP>
- <doc:IN-A,(C)>
- <doc:OUT-(C),A>
- <doc:ADC-HL,SP>
- <doc:LD-SP,(nn)>
- <doc:LDI>
- <doc:CPI>
- <doc:INI>
- <doc:OUTI>
- <doc:LDD>
- <doc:CPD>
- <doc:IND>
- <doc:OUTD>
- <doc:LDIR>
- <doc:CPIR>
- <doc:INIR>
- <doc:OTIR>
- <doc:LDDR>
- <doc:CPDR>
- <doc:INDR>
- <doc:OTDR>