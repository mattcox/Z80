//
//  Instruction.swift
//  Z80
//
//  Created by Matt Cox on 06/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum Instruction {
/// No operation.
///
/// **Mnemonic**: `NOP`
///
/// **Cycles**: ?
///
	case NOP

/// Load 16-bit immediate into BC.
///
/// **Mnemonic**: `LD BC,nn`
///
/// **Cycles**: ?
///
	case LD_BC_nn(_ immediate: UInt16)

/// Store A into memory pointed to by BC.
///
/// **Mnemonic**: `LD (BC),A`
///
/// **Cycles**: ?
///
	case LD_$BC_A

/// Increment BC.
///
/// **Mnemonic**: `INC BC`
///
/// **Cycles**: ?
///
	case INC_BC

/// Increment B.
///
/// **Mnemonic**: `INC B`
///
/// **Cycles**: ?
///
	case INC_B

/// Decrement B.
///
/// **Mnemonic**: `DEC B`
///
/// **Cycles**: ?
///
	case DEC_B

/// Load 8-bit immediate into B.
///
/// **Mnemonic**: `LD B,n`
///
/// **Cycles**: ?
///
	case LD_B_n(_ immediate: UInt8)

/// Rotate A left.
///
/// **Mnemonic**: `RLCA`
///
/// **Cycles**: ?
///
	case RLCA

/// Swap AF with AF'.
///
/// **Mnemonic**: `EX AF,AF'`
///
/// **Cycles**: ?
///
	case EX_AF_AF₁

/// Add BC to HL.
///
/// **Mnemonic**: `ADD HL,BC`
///
/// **Cycles**: ?
///
	case ADD_HL_BC

/// Load A from memory pointed to by BC.
///
/// **Mnemonic**: `LD A,(BC)`
///
/// **Cycles**: ?
///
	case LD_A_$BC

/// Decrement BC.
///
/// **Mnemonic**: `DEC BC`
///
/// **Cycles**: ?
///
	case DEC_BC

/// Increment C.
///
/// **Mnemonic**: `INC C`
///
/// **Cycles**: ?
///
	case INC_C

/// Decrement C.
///
/// **Mnemonic**: `DEC C`
///
/// **Cycles**: ?
///
	case DEC_C

/// Load 8-bit immediate into C.
///
/// **Mnemonic**: `LD C,n`
///
/// **Cycles**: ?
///
	case LD_C_n(_ immediate: UInt8)

/// Rotate A right.
///
/// **Mnemonic**: `RRCA`
///
/// **Cycles**: ?
///
	case RRCA

/// Decrement B and jump if not zero.
///
/// **Mnemonic**: `DJNZ e`
///
/// **Cycles**: ?
///
	case DJNZ_e(_ offset: Int8)

/// Load 16-bit immediate into DE.
///
/// **Mnemonic**: `LD DE,nn`
///
/// **Cycles**: ?
///
	case LD_DE_nn(_ immediate: UInt16)

/// Store A into memory pointed to by DE.
///
/// **Mnemonic**: `LD (DE),A`
///
/// **Cycles**: ?
///
	case LD_$DE_A

/// Increment DE.
///
/// **Mnemonic**: `INC DE`
///
/// **Cycles**: ?
///
	case INC_DE

/// Increment D.
///
/// **Mnemonic**: `INC D`
///
/// **Cycles**: ?
///
	case INC_D

/// Decrement D.
///
/// **Mnemonic**: `DEC D`
///
/// **Cycles**: ?
///
	case DEC_D

/// Load 8-bit immediate into D.
///
/// **Mnemonic**: `LD D,n`
///
/// **Cycles**: ?
///
	case LD_D_n(_ immediate: UInt8)

/// Rotate A left through carry.
///
/// **Mnemonic**: `RLA`
///
/// **Cycles**: ?
///
	case RLA

/// Relative jump by signed immediate.
///
/// **Mnemonic**: `JR e`
///
/// **Cycles**: ?
///
	case JR_e(_ offset: Int8)

/// Add DE to HL.
///
/// **Mnemonic**: `ADD HL,DE`
///
/// **Cycles**: ?
///
	case ADD_HL_DE

/// Load A from memory pointed to by DE.
///
/// **Mnemonic**: `LD A,(DE)`
///
/// **Cycles**: ?
///
	case LD_A_$DE

/// Decrement DE.
///
/// **Mnemonic**: `DEC DE`
///
/// **Cycles**: ?
///
	case DEC_DE

/// Increment E.
///
/// **Mnemonic**: `INC E`
///
/// **Cycles**: ?
///
	case INC_E

/// Decrement E.
///
/// **Mnemonic**: `DEC E`
///
/// **Cycles**: ?
///
	case DEC_E

/// Load 8-bit immediate into E.
///
/// **Mnemonic**: `LD E,n`
///
/// **Cycles**: ?
///
	case LD_E_n(_ immediate: UInt8)

/// Rotate A right through carry.
///
/// **Mnemonic**: `RRA`
///
/// **Cycles**: ?
///
	case RRA

/// Relative jump by signed immediate if not zero.
///
/// **Mnemonic**: `JR NZ,e`
///
/// **Cycles**: ?
///
	case JR_NZ_e(_ offset: Int8)

/// Load 16-bit immediate into HL.
///
/// **Mnemonic**: `LD HL,nn`
///
/// **Cycles**: ?
///
	case LD_HL_nn(_ immediate: UInt16)

/// Store HL into memory at immediate address.
///
/// **Mnemonic**: `LD (nn),HL`
///
/// **Cycles**: ?
///
	case LD_$nn_HL(_ address: UInt16)

/// Increment HL.
///
/// **Mnemonic**: `INC HL`
///
/// **Cycles**: ?
///
	case INC_HL

/// Increment H.
///
/// **Mnemonic**: `INC H`
///
/// **Cycles**: ?
///
	case INC_H

/// Decrement H.
///
/// **Mnemonic**: `DEC H`
///
/// **Cycles**: ?
///
	case DEC_H

/// Load 8-bit immediate into H.
///
/// **Mnemonic**: `LD H,n`
///
/// **Cycles**: ?
///
	case LD_H_n(_ immediate: UInt8)

/// Decimal adjust A.
///
/// **Mnemonic**: `DAA`
///
/// **Cycles**: ?
///
	case DAA

/// Relative jump by signed immediate if zero.
///
/// **Mnemonic**: `JR Z,e`
///
/// **Cycles**: ?
///
	case JR_Z_e(_ offset: Int8)

/// Add HL to HL.
///
/// **Mnemonic**: `ADD HL,HL`
///
/// **Cycles**: ?
///
	case ADD_HL_HL

/// Load HL from memory at immediate address.
///
/// **Mnemonic**: `LD HL,(nn)`
///
/// **Cycles**: ?
///
	case LD_HL_$nn(_ address: UInt16)

/// Decrement HL.
///
/// **Mnemonic**: `DEC HL`
///
/// **Cycles**: ?
///
	case DEC_HL

/// Increment L.
///
/// **Mnemonic**: `INC L`
///
/// **Cycles**: ?
///
	case INC_L

/// Decrement L.
///
/// **Mnemonic**: `DEC L`
///
/// **Cycles**: ?
///
	case DEC_L

/// Load 8-bit immediate into L.
///
/// **Mnemonic**: `LD L,n`
///
/// **Cycles**: ?
///
	case LD_L_n(_ immediate: UInt8)

/// Complement A.
///
/// **Mnemonic**: `CPL`
///
/// **Cycles**: ?
///
	case CPL

/// Relative jump by signed immediate if no carry.
///
/// **Mnemonic**: `JR NC,e`
///
/// **Cycles**: ?
///
	case JR_NC_e(_ offset: Int8)

/// Load 16-bit immediate into SP.
///
/// **Mnemonic**: `LD SP,nn`
///
/// **Cycles**: ?
///
	case LD_SP_nn(_ immediate: UInt16)

/// Store A into memory at immediate address.
///
/// **Mnemonic**: `LD (nn),A`
///
/// **Cycles**: ?
///
	case LD_$nn_A(_ address: UInt16)

/// Increment SP.
///
/// **Mnemonic**: `INC SP`
///
/// **Cycles**: ?
///
	case INC_SP

/// Increment value pointed by HL.
///
/// **Mnemonic**: `INC (HL)`
///
/// **Cycles**: ?
///
	case INC_$HL

/// Decrement value pointed by HL.
///
/// **Mnemonic**: `DEC (HL)`
///
/// **Cycles**: ?
///
	case DEC_$HL

/// Load 8-bit immediate into memory pointed by HL.
///
/// **Mnemonic**: `LD (HL),n`
///
/// **Cycles**: ?
///
	case LD_$HL_n(_ immediate: UInt8)

/// Set carry flag.
///
/// **Mnemonic**: `SCF`
///
/// **Cycles**: ?
///
	case SCF

/// Relative jump by signed immediate if carry.
///
/// **Mnemonic**: `JR C,e`
///
/// **Cycles**: ?
///
	case JR_C_e(_ offset: Int8)

/// Add SP to HL.
///
/// **Mnemonic**: `ADD HL,SP`
///
/// **Cycles**: ?
///
	case ADD_HL_SP

/// Load A from memory at immediate address.
///
/// **Mnemonic**: `LD A,(nn)`
///
/// **Cycles**: ?
///
	case LD_A_$nn(_ address: UInt16)

/// Decrement SP.
///
/// **Mnemonic**: `DEC SP`
///
/// **Cycles**: ?
///
	case DEC_SP

/// Increment A.
///
/// **Mnemonic**: `INC A`
///
/// **Cycles**: ?
///
	case INC_A

/// Decrement A.
///
/// **Mnemonic**: `DEC A`
///
/// **Cycles**: ?
///
	case DEC_A

/// Load 8-bit immediate into A.
///
/// **Mnemonic**: `LD A,n`
///
/// **Cycles**: ?
///
	case LD_A_n(_ immediate: UInt8)

/// Complement carry flag.
///
/// **Mnemonic**: `CCF`
///
/// **Cycles**: ?
///
	case CCF

/// Load B into B.
///
/// **Mnemonic**: `LD B,B`
///
/// **Cycles**: ?
///
	case LD_B_B

/// Load C into B.
///
/// **Mnemonic**: `LD B,C`
///
/// **Cycles**: ?
///
	case LD_B_C

/// Load D into B.
///
/// **Mnemonic**: `LD B,D`
///
/// **Cycles**: ?
///
	case LD_B_D

/// Load E into B.
///
/// **Mnemonic**: `LD B,E`
///
/// **Cycles**: ?
///
	case LD_B_E

/// Load H into B.
///
/// **Mnemonic**: `LD B,H`
///
/// **Cycles**: ?
///
	case LD_B_H

/// Load L into B.
///
/// **Mnemonic**: `LD B,L`
///
/// **Cycles**: ?
///
	case LD_B_L

/// Load (HL) into B.
///
/// **Mnemonic**: `LD B,(HL)`
///
/// **Cycles**: ?
///
	case LD_B_$HL

/// Load A into B.
///
/// **Mnemonic**: `LD B,A`
///
/// **Cycles**: ?
///
	case LD_B_A

/// Load B into C.
///
/// **Mnemonic**: `LD C,B`
///
/// **Cycles**: ?
///
	case LD_C_B

/// Load C into C.
///
/// **Mnemonic**: `LD C,C`
///
/// **Cycles**: ?
///
	case LD_C_C

/// Load D into C.
///
/// **Mnemonic**: `LD C,D`
///
/// **Cycles**: ?
///
	case LD_C_D

/// Load E into C.
///
/// **Mnemonic**: `LD C,E`
///
/// **Cycles**: ?
///
	case LD_C_E

/// Load H into C.
///
/// **Mnemonic**: `LD C,H`
///
/// **Cycles**: ?
///
	case LD_C_H

/// Load L into C.
///
/// **Mnemonic**: `LD C,L`
///
/// **Cycles**: ?
///
	case LD_C_L

/// Load (HL) into C.
///
/// **Mnemonic**: `LD C,(HL)`
///
/// **Cycles**: ?
///
	case LD_C_$HL

/// Load A into C.
///
/// **Mnemonic**: `LD C,A`
///
/// **Cycles**: ?
///
	case LD_C_A

/// Load B into D.
///
/// **Mnemonic**: `LD D,B`
///
/// **Cycles**: ?
///
	case LD_D_B

/// Load C into D.
///
/// **Mnemonic**: `LD D,C`
///
/// **Cycles**: ?
///
	case LD_D_C

/// Load D into D.
///
/// **Mnemonic**: `LD D,D`
///
/// **Cycles**: ?
///
	case LD_D_D

/// Load E into D.
///
/// **Mnemonic**: `LD D,E`
///
/// **Cycles**: ?
///
	case LD_D_E

/// Load H into D.
///
/// **Mnemonic**: `LD D,H`
///
/// **Cycles**: ?
///
	case LD_D_H

/// Load L into D.
///
/// **Mnemonic**: `LD D,L`
///
/// **Cycles**: ?
///
	case LD_D_L

/// Load (HL) into D.
///
/// **Mnemonic**: `LD D,(HL)`
///
/// **Cycles**: ?
///
	case LD_D_$HL

/// Load A into D.
///
/// **Mnemonic**: `LD D,A`
///
/// **Cycles**: ?
///
	case LD_D_A

/// Load B into E.
///
/// **Mnemonic**: `LD E,B`
///
/// **Cycles**: ?
///
	case LD_E_B

/// Load C into E.
///
/// **Mnemonic**: `LD E,C`
///
/// **Cycles**: ?
///
	case LD_E_C

/// Load D into E.
///
/// **Mnemonic**: `LD E,D`
///
/// **Cycles**: ?
///
	case LD_E_D

/// Load E into E.
///
/// **Mnemonic**: `LD E,E`
///
/// **Cycles**: ?
///
	case LD_E_E

/// Load H into E.
///
/// **Mnemonic**: `LD E,H`
///
/// **Cycles**: ?
///
	case LD_E_H

/// Load L into E.
///
/// **Mnemonic**: `LD E,L`
///
/// **Cycles**: ?
///
	case LD_E_L

/// Load (HL) into E.
///
/// **Mnemonic**: `LD E,(HL)`
///
/// **Cycles**: ?
///
	case LD_E_$HL

/// Load A into E.
///
/// **Mnemonic**: `LD E,A`
///
/// **Cycles**: ?
///
	case LD_E_A

/// Load B into H.
///
/// **Mnemonic**: `LD H,B`
///
/// **Cycles**: ?
///
	case LD_H_B

/// Load C into H.
///
/// **Mnemonic**: `LD H,C`
///
/// **Cycles**: ?
///
	case LD_H_C

/// Load D into H.
///
/// **Mnemonic**: `LD H,D`
///
/// **Cycles**: ?
///
	case LD_H_D

/// Load E into H.
///
/// **Mnemonic**: `LD H,E`
///
/// **Cycles**: ?
///
	case LD_H_E

/// Load H into H.
///
/// **Mnemonic**: `LD H,H`
///
/// **Cycles**: ?
///
	case LD_H_H

/// Load L into H.
///
/// **Mnemonic**: `LD H,L`
///
/// **Cycles**: ?
///
	case LD_H_L

/// Load (HL) into H.
///
/// **Mnemonic**: `LD H,(HL)`
///
/// **Cycles**: ?
///
	case LD_H_$HL

/// Load A into H.
///
/// **Mnemonic**: `LD H,A`
///
/// **Cycles**: ?
///
	case LD_H_A

/// Load B into L.
///
/// **Mnemonic**: `LD L,B`
///
/// **Cycles**: ?
///
	case LD_L_B

/// Load C into L.
///
/// **Mnemonic**: `LD L,C`
///
/// **Cycles**: ?
///
	case LD_L_C

/// Load D into L.
///
/// **Mnemonic**: `LD L,D`
///
/// **Cycles**: ?
///
	case LD_L_D

/// Load E into L.
///
/// **Mnemonic**: `LD L,E`
///
/// **Cycles**: ?
///
	case LD_L_E

/// Load H into L.
///
/// **Mnemonic**: `LD L,H`
///
/// **Cycles**: ?
///
	case LD_L_H

/// Load L into L.
///
/// **Mnemonic**: `LD L,L`
///
/// **Cycles**: ?
///
	case LD_L_L

/// Load (HL) into L.
///
/// **Mnemonic**: `LD L,(HL)`
///
/// **Cycles**: ?
///
	case LD_L_$HL

/// Load A into L.
///
/// **Mnemonic**: `LD L,A`
///
/// **Cycles**: ?
///
	case LD_L_A

/// Load B into (HL).
///
/// **Mnemonic**: `LD (HL),B`
///
/// **Cycles**: ?
///
	case LD_$HL_B

/// Load C into (HL).
///
/// **Mnemonic**: `LD (HL),C`
///
/// **Cycles**: ?
///
	case LD_$HL_C

/// Load D into (HL).
///
/// **Mnemonic**: `LD (HL),D`
///
/// **Cycles**: ?
///
	case LD_$HL_D

/// Load E into (HL).
///
/// **Mnemonic**: `LD (HL),E`
///
/// **Cycles**: ?
///
	case LD_$HL_E

/// Load H into (HL).
///
/// **Mnemonic**: `LD (HL),H`
///
/// **Cycles**: ?
///
	case LD_$HL_H

/// Load L into (HL).
///
/// **Mnemonic**: `LD (HL),L`
///
/// **Cycles**: ?
///
	case LD_$HL_L

/// Halt.
///
/// **Mnemonic**: `HALT`
///
/// **Cycles**: ?
///
	case HALT

/// Load A into (HL).
///
/// **Mnemonic**: `LD (HL),A`
///
/// **Cycles**: ?
///
	case LD_$HL_A

/// Load B into A.
///
/// **Mnemonic**: `LD A,B`
///
/// **Cycles**: ?
///
	case LD_A_B

/// Load C into A.
///
/// **Mnemonic**: `LD A,C`
///
/// **Cycles**: ?
///
	case LD_A_C

/// Load D into A.
///
/// **Mnemonic**: `LD A,D`
///
/// **Cycles**: ?
///
	case LD_A_D

/// Load E into A.
///
/// **Mnemonic**: `LD A,E`
///
/// **Cycles**: ?
///
	case LD_A_E

/// Load H into A.
///
/// **Mnemonic**: `LD A,H`
///
/// **Cycles**: ?
///
	case LD_A_H

/// Load L into A.
///
/// **Mnemonic**: `LD A,L`
///
/// **Cycles**: ?
///
	case LD_A_L

/// Load (HL) into A.
///
/// **Mnemonic**: `LD A,(HL)`
///
/// **Cycles**: ?
///
	case LD_A_$HL

/// Load A into A.
///
/// **Mnemonic**: `LD A,A`
///
/// **Cycles**: ?
///
	case LD_A_A

/// Add B to A.
///
/// **Mnemonic**: `ADD A,B`
///
/// **Cycles**: ?
///
	case ADD_A_B

/// Add C to A.
///
/// **Mnemonic**: `ADD A,C`
///
/// **Cycles**: ?
///
	case ADD_A_C

/// Add D to A.
///
/// **Mnemonic**: `ADD A,D`
///
/// **Cycles**: ?
///
	case ADD_A_D

/// Add E to A.
///
/// **Mnemonic**: `ADD A,E`
///
/// **Cycles**: ?
///
	case ADD_A_E

/// Add H to A.
///
/// **Mnemonic**: `ADD A,H`
///
/// **Cycles**: ?
///
	case ADD_A_H

/// Add L to A.
///
/// **Mnemonic**: `ADD A,L`
///
/// **Cycles**: ?
///
	case ADD_A_L

/// Add (HL) to A.
///
/// **Mnemonic**: `ADD A,(HL)`
///
/// **Cycles**: ?
///
	case ADD_A_$HL

/// Add A to A.
///
/// **Mnemonic**: `ADD A,A`
///
/// **Cycles**: ?
///
	case ADD_A_A

/// Add B and carry to A.
///
/// **Mnemonic**: `ADC A,B`
///
/// **Cycles**: ?
///
	case ADC_A_B

/// Add C and carry to A.
///
/// **Mnemonic**: `ADC A,C`
///
/// **Cycles**: ?
///
	case ADC_A_C

/// Add D and carry to A.
///
/// **Mnemonic**: `ADC A,D`
///
/// **Cycles**: ?
///
	case ADC_A_D

/// Add E and carry to A.
///
/// **Mnemonic**: `ADC A,E`
///
/// **Cycles**: ?
///
	case ADC_A_E

/// Add H and carry to A.
///
/// **Mnemonic**: `ADC A,H`
///
/// **Cycles**: ?
///
	case ADC_A_H

/// Add L and carry to A.
///
/// **Mnemonic**: `ADC A,L`
///
/// **Cycles**: ?
///
	case ADC_A_L

/// Add (HL) and carry to A.
///
/// **Mnemonic**: `ADC A,(HL)`
///
/// **Cycles**: ?
///
	case ADC_A_$HL

/// Add A and carry to A.
///
/// **Mnemonic**: `ADC A,A`
///
/// **Cycles**: ?
///
	case ADC_A_A

/// Subtract B from A.
///
/// **Mnemonic**: `SUB B`
///
/// **Cycles**: ?
///
	case SUB_B

/// Subtract C from A.
///
/// **Mnemonic**: `SUB C`
///
/// **Cycles**: ?
///
	case SUB_C

/// Subtract D from A.
///
/// **Mnemonic**: `SUB D`
///
/// **Cycles**: ?
///
	case SUB_D

/// Subtract E from A.
///
/// **Mnemonic**: `SUB E`
///
/// **Cycles**: ?
///
	case SUB_E

/// Subtract H from A.
///
/// **Mnemonic**: `SUB H`
///
/// **Cycles**: ?
///
	case SUB_H

/// Subtract L from A.
///
/// **Mnemonic**: `SUB L`
///
/// **Cycles**: ?
///
	case SUB_L

/// Subtract (HL) from A.
///
/// **Mnemonic**: `SUB (HL)`
///
/// **Cycles**: ?
///
	case SUB_$HL

/// Subtract A from A.
///
/// **Mnemonic**: `SUB A`
///
/// **Cycles**: ?
///
	case SUB_A

/// Subtract B and carry from A.
///
/// **Mnemonic**: `SBC A,B`
///
/// **Cycles**: ?
///
	case SBC_A_B

/// Subtract C and carry from A.
///
/// **Mnemonic**: `SBC A,C`
///
/// **Cycles**: ?
///
	case SBC_A_C

/// Subtract D and carry from A.
///
/// **Mnemonic**: `SBC A,D`
///
/// **Cycles**: ?
///
	case SBC_A_D

/// Subtract E and carry from A.
///
/// **Mnemonic**: `SBC A,E`
///
/// **Cycles**: ?
///
	case SBC_A_E

/// Subtract H and carry from A.
///
/// **Mnemonic**: `SBC A,H`
///
/// **Cycles**: ?
///
	case SBC_A_H

/// Subtract L and carry from A.
///
/// **Mnemonic**: `SBC A,L`
///
/// **Cycles**: ?
///
	case SBC_A_L

/// Subtract (HL) and carry from A.
///
/// **Mnemonic**: `SBC A,(HL)`
///
/// **Cycles**: ?
///
	case SBC_A_$HL

/// Subtract A and carry from A.
///
/// **Mnemonic**: `SBC A,A`
///
/// **Cycles**: ?
///
	case SBC_A_A

/// Logical AND B with A.
///
/// **Mnemonic**: `AND B`
///
/// **Cycles**: ?
///
	case AND_B

/// Logical AND C with A.
///
/// **Mnemonic**: `AND C`
///
/// **Cycles**: ?
///
	case AND_C

/// Logical AND D with A.
///
/// **Mnemonic**: `AND D`
///
/// **Cycles**: ?
///
	case AND_D

/// Logical AND E with A.
///
/// **Mnemonic**: `AND E`
///
/// **Cycles**: ?
///
	case AND_E

/// Logical AND H with A.
///
/// **Mnemonic**: `AND H`
///
/// **Cycles**: ?
///
	case AND_H

/// Logical AND L with A.
///
/// **Mnemonic**: `AND L`
///
/// **Cycles**: ?
///
	case AND_L

/// Logical AND (HL) with A.
///
/// **Mnemonic**: `AND (HL)`
///
/// **Cycles**: ?
///
	case AND_$HL

/// Logical AND A with A.
///
/// **Mnemonic**: `AND A`
///
/// **Cycles**: ?
///
	case AND_A

/// Logical XOR B with A.
///
/// **Mnemonic**: `XOR B`
///
/// **Cycles**: ?
///
	case XOR_B

/// Logical XOR C with A.
///
/// **Mnemonic**: `XOR C`
///
/// **Cycles**: ?
///
	case XOR_C

/// Logical XOR D with A.
///
/// **Mnemonic**: `XOR D`
///
/// **Cycles**: ?
///
	case XOR_D

/// Logical XOR E with A.
///
/// **Mnemonic**: `XOR E`
///
/// **Cycles**: ?
///
	case XOR_E

/// Logical XOR H with A.
///
/// **Mnemonic**: `XOR H`
///
/// **Cycles**: ?
///
	case XOR_H

/// Logical XOR L with A.
///
/// **Mnemonic**: `XOR L`
///
/// **Cycles**: ?
///
	case XOR_L

/// Logical XOR (HL) with A.
///
/// **Mnemonic**: `XOR (HL)`
///
/// **Cycles**: ?
///
	case XOR_$HL

/// Logical XOR A with A.
///
/// **Mnemonic**: `XOR A`
///
/// **Cycles**: ?
///
	case XOR_A

/// Logical OR B with A.
///
/// **Mnemonic**: `OR B`
///
/// **Cycles**: ?
///
	case OR_B

/// Logical OR C with A.
///
/// **Mnemonic**: `OR C`
///
/// **Cycles**: ?
///
	case OR_C

/// Logical OR D with A.
///
/// **Mnemonic**: `OR D`
///
/// **Cycles**: ?
///
	case OR_D

/// Logical OR E with A.
///
/// **Mnemonic**: `OR E`
///
/// **Cycles**: ?
///
	case OR_E

/// Logical OR H with A.
///
/// **Mnemonic**: `OR H`
///
/// **Cycles**: ?
///
	case OR_H

/// Logical OR L with A.
///
/// **Mnemonic**: `OR L`
///
/// **Cycles**: ?
///
	case OR_L

/// Logical OR (HL) with A.
///
/// **Mnemonic**: `OR (HL)`
///
/// **Cycles**: ?
///
	case OR_$HL

/// Logical OR A with A.
///
/// **Mnemonic**: `OR A`
///
/// **Cycles**: ?
///
	case OR_A

/// Compare B with A.
///
/// **Mnemonic**: `CP B`
///
/// **Cycles**: ?
///
	case CP_B

/// Compare C with A.
///
/// **Mnemonic**: `CP C`
///
/// **Cycles**: ?
///
	case CP_C

/// Compare D with A.
///
/// **Mnemonic**: `CP D`
///
/// **Cycles**: ?
///
	case CP_D

/// Compare E with A.
///
/// **Mnemonic**: `CP E`
///
/// **Cycles**: ?
///
	case CP_E

/// Compare H with A.
///
/// **Mnemonic**: `CP H`
///
/// **Cycles**: ?
///
	case CP_H

/// Compare L with A.
///
/// **Mnemonic**: `CP L`
///
/// **Cycles**: ?
///
	case CP_L

/// Compare (HL) with A.
///
/// **Mnemonic**: `CP (HL)`
///
/// **Cycles**: ?
///
	case CP_$HL

/// Compare A with A.
///
/// **Mnemonic**: `CP A`
///
/// **Cycles**: ?
///
	case CP_A

/// Return if not zero.
///
/// **Mnemonic**: `RET NZ`
///
/// **Cycles**: ?
///
	case RET_NZ

/// Pop BC from stack.
///
/// **Mnemonic**: `POP BC`
///
/// **Cycles**: ?
///
	case POP_BC

/// Jump to address if not zero.
///
/// **Mnemonic**: `JP NZ,nn`
///
/// **Cycles**: ?
///
	case JP_NZ_nn(_ address: UInt16)

/// Jump to address.
///
/// **Mnemonic**: `JP nn`
///
/// **Cycles**: ?
///
	case JP_nn(_ address: UInt16)

/// Call subroutine if not zero.
///
/// **Mnemonic**: `CALL NZ,nn`
///
/// **Cycles**: ?
///
	case CALL_NZ_nn(_ address: UInt16)

/// Push BC onto stack.
///
/// **Mnemonic**: `PUSH BC`
///
/// **Cycles**: ?
///
	case PUSH_BC

/// Add 8-bit immediate to A.
///
/// **Mnemonic**: `ADD A,n`
///
/// **Cycles**: ?
///
	case ADD_A_n(_ immediate: UInt8)

/// Restart to address 0x00.
///
/// **Mnemonic**: `RST 0`
///
/// **Cycles**: ?
///
	case RST_0

/// Return if zero.
///
/// **Mnemonic**: `RET Z`
///
/// **Cycles**: ?
///
	case RET_Z

/// Return.
///
/// **Mnemonic**: `RET`
///
/// **Cycles**: ?
///
	case RET

/// Jump to address if zero.
///
/// **Mnemonic**: `JP Z,nn`
///
/// **Cycles**: ?
///
	case JP_Z_nn(_ address: UInt16)

/// CB prefix.
///
/// **Mnemonic**: `CB prefix`
///
/// **Cycles**: ?
///
	case CB(_ instruction: BitInstruction)

/// Call subroutine if zero.
///
/// **Mnemonic**: `CALL Z,nn`
///
/// **Cycles**: ?
///
	case CALL_Z_nn(_ address: UInt16)

/// Call subroutine.
///
/// **Mnemonic**: `CALL nn`
///
/// **Cycles**: ?
///
	case CALL_nn(_ address: UInt16)

/// Add 8-bit immediate and carry to A.
///
/// **Mnemonic**: `ADC A,n`
///
/// **Cycles**: ?
///
	case ADC_A_n(_ immediate: UInt8)

/// Restart to address 0x08.
///
/// **Mnemonic**: `RST 8`
///
/// **Cycles**: ?
///
	case RST_8

/// Return if no carry.
///
/// **Mnemonic**: `RET NC`
///
/// **Cycles**: ?
///
	case RET_NC

/// Pop DE from stack.
///
/// **Mnemonic**: `POP DE`
///
/// **Cycles**: ?
///
	case POP_DE

/// Jump to address if no carry.
///
/// **Mnemonic**: `JP NC,nn`
///
/// **Cycles**: ?
///
	case JP_NC_nn(_ address: UInt16)

/// Output A to port (n).
///
/// **Mnemonic**: `OUT (n),A`
///
/// **Cycles**: ?
///
	case OUT_$n_A(_ port: UInt8)

/// Call subroutine if no carry.
///
/// **Mnemonic**: `CALL NC,nn`
///
/// **Cycles**: ?
///
	case CALL_NC_nn(_ address: UInt16)

/// Push DE onto stack.
///
/// **Mnemonic**: `PUSH DE`
///
/// **Cycles**: ?
///
	case PUSH_DE

/// Subtract 8-bit immediate from A.
///
/// **Mnemonic**: `SUB n`
///
/// **Cycles**: ?
///
	case SUB_n(_ immediate: UInt8)

/// Restart to address 0x10.
///
/// **Mnemonic**: `RST 10`
///
/// **Cycles**: ?
///
	case RST_10

/// Return if carry.
///
/// **Mnemonic**: `RET C`
///
/// **Cycles**: ?
///
	case RET_C

/// Exchange DE, HL with shadow registers.
///
/// **Mnemonic**: `EXX`
///
/// **Cycles**: ?
///
	case EXX

/// Jump to address if carry.
///
/// **Mnemonic**: `JP C,nn`
///
/// **Cycles**: ?
///
	case JP_C_nn(_ address: UInt16)

/// Input to A from port (n).
///
/// **Mnemonic**: `IN A,(n)`
///
/// **Cycles**: ?
///
	case IN_A_$n(_ port: UInt8)

/// Call subroutine if carry.
///
/// **Mnemonic**: `CALL C,nn`
///
/// **Cycles**: ?
///
	case CALL_C_nn(_ address: UInt16)

/// DD prefix.
///
/// **Mnemonic**: `DD prefix`
///
/// **Cycles**: ?
///
	case DD(_ instruction: IXInstruction)

/// Subtract 8-bit immediate and carry from A.
///
/// **Mnemonic**: `SBC A,n`
///
/// **Cycles**: ?
///
	case SBC_A_n(_ immediate: UInt8)

/// Restart to address 0x18.
///
/// **Mnemonic**: `RST 18`
///
/// **Cycles**: ?
///
	case RST_18

/// Return if parity odd.
///
/// **Mnemonic**: `RET PO`
///
/// **Cycles**: ?
///
	case RET_PO

/// Pop HL from stack.
///
/// **Mnemonic**: `POP HL`
///
/// **Cycles**: ?
///
	case POP_HL

/// Jump to address if parity odd.
///
/// **Mnemonic**: `JP PO,nn`
///
/// **Cycles**: ?
///
	case JP_PO_nn(_ address: UInt16)

/// Exchange HL with value at (SP).
///
/// **Mnemonic**: `EX (SP),HL`
///
/// **Cycles**: ?
///
	case EX_$SP_HL

/// Call subroutine if parity odd.
///
/// **Mnemonic**: `CALL PO,nn`
///
/// **Cycles**: ?
///
	case CALL_PO_nn(_ address: UInt16)

/// Push HL onto stack.
///
/// **Mnemonic**: `PUSH HL`
///
/// **Cycles**: ?
///
	case PUSH_HL

/// Logical AND 8-bit immediate with A.
///
/// **Mnemonic**: `AND n`
///
/// **Cycles**: ?
///
	case AND_n(_ immediate: UInt8)

/// Restart to address 0x20.
///
/// **Mnemonic**: `RST 20`
///
/// **Cycles**: ?
///
	case RST_20

/// Return if parity even.
///
/// **Mnemonic**: `RET PE`
///
/// **Cycles**: ?
///
	case RET_PE

/// Jump to address contained in HL.
///
/// **Mnemonic**: `JP (HL)`
///
/// **Cycles**: ?
///
	case JP_$HL

/// Jump to address if parity even.
///
/// **Mnemonic**: `JP PE,nn`
///
/// **Cycles**: ?
///
	case JP_PE_nn(_ address: UInt16)

/// Exchange DE with HL.
///
/// **Mnemonic**: `EX DE,HL`
///
/// **Cycles**: ?
///
	case EX_DE_HL

/// Call subroutine if parity even.
///
/// **Mnemonic**: `CALL PE,nn`
///
/// **Cycles**: ?
///
	case CALL_PE_nn(_ address: UInt16)

/// ED prefix.
///
/// **Mnemonic**: `ED prefix`
///
/// **Cycles**: ?
///
	case ED(_ instruction: ExtendedInstruction)

/// Logical XOR 8-bit immediate with A.
///
/// **Mnemonic**: `XOR n`
///
/// **Cycles**: ?
///
	case XOR_n(_ immediate: UInt8)

/// Restart to address 0x28.
///
/// **Mnemonic**: `RST 28`
///
/// **Cycles**: ?
///
	case RST_28

/// Return if positive.
///
/// **Mnemonic**: `RET P`
///
/// **Cycles**: ?
///
	case RET_P

/// Pop AF from stack.
///
/// **Mnemonic**: `POP AF`
///
/// **Cycles**: ?
///
	case POP_AF

/// Jump to address if positive.
///
/// **Mnemonic**: `JP P,nn`
///
/// **Cycles**: ?
///
	case JP_P_nn(_ address: UInt16)

/// Disable interrupts.
///
/// **Mnemonic**: `DI`
///
/// **Cycles**: ?
///
	case DI

/// Call subroutine if positive.
///
/// **Mnemonic**: `CALL P,nn`
///
/// **Cycles**: ?
///
	case CALL_P_nn(_ address: UInt16)

/// Push AF onto stack.
///
/// **Mnemonic**: `PUSH AF`
///
/// **Cycles**: ?
///
	case PUSH_AF

/// Logical OR 8-bit immediate with A.
///
/// **Mnemonic**: `OR n`
///
/// **Cycles**: ?
///
	case OR_n(_ immediate: UInt8)

/// Restart to address 0x30.
///
/// **Mnemonic**: `RST 30`
///
/// **Cycles**: ?
///
	case RST_30

/// Return if minus.
///
/// **Mnemonic**: `RET M`
///
/// **Cycles**: ?
///
	case RET_M

/// Load SP with HL.
///
/// **Mnemonic**: `LD SP,HL`
///
/// **Cycles**: ?
///
	case LD_SP_HL

/// Jump to address if minus.
///
/// **Mnemonic**: `JP M,nn`
///
/// **Cycles**: ?
///
	case JP_M_nn(_ address: UInt16)

/// Enable interrupts.
///
/// **Mnemonic**: `EI`
///
/// **Cycles**: ?
///
	case EI

/// Call subroutine if minus.
///
/// **Mnemonic**: `CALL M,nn`
///
/// **Cycles**: ?
///
	case CALL_M_nn(_ address: UInt16)

/// FD prefix.
///
/// **Mnemonic**: `FD prefix`
///
/// **Cycles**: ?
///
	case FD(_ instruction: IYInstruction)

/// Compare 8-bit immediate with A.
///
/// **Mnemonic**: `CP n`
///
/// **Cycles**: ?
///
	case CP_n(_ immediate: UInt8)

/// Restart to address 0x38.
///
/// **Mnemonic**: `RST 38`
///
/// **Cycles**: ?
///
	case RST_38
	
/// An unknown instruction.
///
/// This is mostly used when deserialising instructions from memory. The
/// data for the instruction is maintained, even though the instruction
/// itself does not map to a known operation.
///
/// Unsupported instructions are treated as a ``NOP`` instruction.
///
	case unknown(byte: UInt8)
}

extension Instruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x00:
				self = .NOP
			case 0x01:
				self = .LD_BC_nn(data.read(offset))
				offset += 2
			case 0x02:
				self = .LD_$BC_A
			case 0x03:
				self = .INC_BC
			case 0x04:
				self = .INC_B
			case 0x05:
				self = .DEC_B
			case 0x06:
				self = .LD_B_n(data.read(offset))
				offset += 1
			case 0x07:
				self = .RLCA
			case 0x08:
				self = .EX_AF_AF₁
			case 0x09:
				self = .ADD_HL_BC
			case 0x0A:
				self = .LD_A_$BC
			case 0x0B:
				self = .DEC_BC
			case 0x0C:
				self = .INC_C
			case 0x0D:
				self = .DEC_C
			case 0x0E:
				self = .LD_C_n(data.read(offset))
				offset += 1
			case 0x0F:
				self = .RRCA
			case 0x10:
				self = .DJNZ_e(data.read(offset))
				offset += 1
			case 0x11:
				self = .LD_DE_nn(data.read(offset))
				offset += 2
			case 0x12:
				self = .LD_$DE_A
			case 0x13:
				self = .INC_DE
			case 0x14:
				self = .INC_D
			case 0x15:
				self = .DEC_D
			case 0x16:
				self = .LD_D_n(data.read(offset))
				offset += 1
			case 0x17:
				self = .RLA
			case 0x18:
				self = .JR_e(data.read(offset))
				offset += 1
			case 0x19:
				self = .ADD_HL_DE
			case 0x1A:
				self = .LD_A_$DE
			case 0x1B:
				self = .DEC_DE
			case 0x1C:
				self = .INC_E
			case 0x1D:
				self = .DEC_E
			case 0x1E:
				self = .LD_E_n(data.read(offset))
				offset += 1
			case 0x1F:
				self = .RRA
			case 0x20:
				self = .JR_NZ_e(data.read(offset))
				offset += 1
			case 0x21:
				self = .LD_HL_nn(data.read(offset))
				offset += 2
			case 0x22:
				self = .LD_$nn_HL(data.read(offset))
				offset += 2
			case 0x23:
				self = .INC_HL
			case 0x24:
				self = .INC_H
			case 0x25:
				self = .DEC_H
			case 0x26:
				self = .LD_H_n(data.read(offset))
				offset += 1
			case 0x27:
				self = .DAA
			case 0x28:
				self = .JR_Z_e(data.read(offset))
				offset += 1
			case 0x29:
				self = .ADD_HL_HL
			case 0x2A:
				self = .LD_HL_$nn(data.read(offset))
				offset += 2
			case 0x2B:
				self = .DEC_HL
			case 0x2C:
				self = .INC_L
			case 0x2D:
				self = .DEC_L
			case 0x2E:
				self = .LD_L_n(data.read(offset))
				offset += 1
			case 0x2F:
				self = .CPL
			case 0x30:
				self = .JR_NC_e(data.read(offset))
				offset += 1
			case 0x31:
				self = .LD_SP_nn(data.read(offset))
				offset += 2
			case 0x32:
				self = .LD_$nn_A(data.read(offset))
				offset += 2
			case 0x33:
				self = .INC_SP
			case 0x34:
				self = .INC_$HL
			case 0x35:
				self = .DEC_$HL
			case 0x36:
				self = .LD_$HL_n(data.read(offset))
				offset += 1
			case 0x37:
				self = .SCF
			case 0x38:
				self = .JR_C_e(data.read(offset))
				offset += 1
			case 0x39:
				self = .ADD_HL_SP
			case 0x3A:
				self = .LD_A_$nn(data.read(offset))
				offset += 2
			case 0x3B:
				self = .DEC_SP
			case 0x3C:
				self = .INC_A
			case 0x3D:
				self = .DEC_A
			case 0x3E:
				self = .LD_A_n(data.read(offset))
				offset += 1
			case 0x3F:
				self = .CCF
			case 0x40:
				self = .LD_B_B
			case 0x41:
				self = .LD_B_C
			case 0x42:
				self = .LD_B_D
			case 0x43:
				self = .LD_B_E
			case 0x44:
				self = .LD_B_H
			case 0x45:
				self = .LD_B_L
			case 0x46:
				self = .LD_B_$HL
			case 0x47:
				self = .LD_B_A
			case 0x48:
				self = .LD_C_B
			case 0x49:
				self = .LD_C_C
			case 0x4A:
				self = .LD_C_D
			case 0x4B:
				self = .LD_C_E
			case 0x4C:
				self = .LD_C_H
			case 0x4D:
				self = .LD_C_L
			case 0x4E:
				self = .LD_C_$HL
			case 0x4F:
				self = .LD_C_A
			case 0x50:
				self = .LD_D_B
			case 0x51:
				self = .LD_D_C
			case 0x52:
				self = .LD_D_D
			case 0x53:
				self = .LD_D_E
			case 0x54:
				self = .LD_D_H
			case 0x55:
				self = .LD_D_L
			case 0x56:
				self = .LD_D_$HL
			case 0x57:
				self = .LD_D_A
			case 0x58:
				self = .LD_E_B
			case 0x59:
				self = .LD_E_C
			case 0x5A:
				self = .LD_E_D
			case 0x5B:
				self = .LD_E_E
			case 0x5C:
				self = .LD_E_H
			case 0x5D:
				self = .LD_E_L
			case 0x5E:
				self = .LD_E_$HL
			case 0x5F:
				self = .LD_E_A
			case 0x60:
				self = .LD_H_B
			case 0x61:
				self = .LD_H_C
			case 0x62:
				self = .LD_H_D
			case 0x63:
				self = .LD_H_E
			case 0x64:
				self = .LD_H_H
			case 0x65:
				self = .LD_H_L
			case 0x66:
				self = .LD_H_$HL
			case 0x67:
				self = .LD_H_A
			case 0x68:
				self = .LD_L_B
			case 0x69:
				self = .LD_L_C
			case 0x6A:
				self = .LD_L_D
			case 0x6B:
				self = .LD_L_E
			case 0x6C:
				self = .LD_L_H
			case 0x6D:
				self = .LD_L_L
			case 0x6E:
				self = .LD_L_$HL
			case 0x6F:
				self = .LD_L_A
			case 0x70:
				self = .LD_$HL_B
			case 0x71:
				self = .LD_$HL_C
			case 0x72:
				self = .LD_$HL_D
			case 0x73:
				self = .LD_$HL_E
			case 0x74:
				self = .LD_$HL_H
			case 0x75:
				self = .LD_$HL_L
			case 0x76:
				self = .HALT
			case 0x77:
				self = .LD_$HL_A
			case 0x78:
				self = .LD_A_B
			case 0x79:
				self = .LD_A_C
			case 0x7A:
				self = .LD_A_D
			case 0x7B:
				self = .LD_A_E
			case 0x7C:
				self = .LD_A_H
			case 0x7D:
				self = .LD_A_L
			case 0x7E:
				self = .LD_A_$HL
			case 0x7F:
				self = .LD_A_A
			case 0x80:
				self = .ADD_A_B
			case 0x81:
				self = .ADD_A_C
			case 0x82:
				self = .ADD_A_D
			case 0x83:
				self = .ADD_A_E
			case 0x84:
				self = .ADD_A_H
			case 0x85:
				self = .ADD_A_L
			case 0x86:
				self = .ADD_A_$HL
			case 0x87:
				self = .ADD_A_A
			case 0x88:
				self = .ADC_A_B
			case 0x89:
				self = .ADC_A_C
			case 0x8A:
				self = .ADC_A_D
			case 0x8B:
				self = .ADC_A_E
			case 0x8C:
				self = .ADC_A_H
			case 0x8D:
				self = .ADC_A_L
			case 0x8E:
				self = .ADC_A_$HL
			case 0x8F:
				self = .ADC_A_A
			case 0x90:
				self = .SUB_B
			case 0x91:
				self = .SUB_C
			case 0x92:
				self = .SUB_D
			case 0x93:
				self = .SUB_E
			case 0x94:
				self = .SUB_H
			case 0x95:
				self = .SUB_L
			case 0x96:
				self = .SUB_$HL
			case 0x97:
				self = .SUB_A
			case 0x98:
				self = .SBC_A_B
			case 0x99:
				self = .SBC_A_C
			case 0x9A:
				self = .SBC_A_D
			case 0x9B:
				self = .SBC_A_E
			case 0x9C:
				self = .SBC_A_H
			case 0x9D:
				self = .SBC_A_L
			case 0x9E:
				self = .SBC_A_$HL
			case 0x9F:
				self = .SBC_A_A
			case 0xA0:
				self = .AND_B
			case 0xA1:
				self = .AND_C
			case 0xA2:
				self = .AND_D
			case 0xA3:
				self = .AND_E
			case 0xA4:
				self = .AND_H
			case 0xA5:
				self = .AND_L
			case 0xA6:
				self = .AND_$HL
			case 0xA7:
				self = .AND_A
			case 0xA8:
				self = .XOR_B
			case 0xA9:
				self = .XOR_C
			case 0xAA:
				self = .XOR_D
			case 0xAB:
				self = .XOR_E
			case 0xAC:
				self = .XOR_H
			case 0xAD:
				self = .XOR_L
			case 0xAE:
				self = .XOR_$HL
			case 0xAF:
				self = .XOR_A
			case 0xB0:
				self = .OR_B
			case 0xB1:
				self = .OR_C
			case 0xB2:
				self = .OR_D
			case 0xB3:
				self = .OR_E
			case 0xB4:
				self = .OR_H
			case 0xB5:
				self = .OR_L
			case 0xB6:
				self = .OR_$HL
			case 0xB7:
				self = .OR_A
			case 0xB8:
				self = .CP_B
			case 0xB9:
				self = .CP_C
			case 0xBA:
				self = .CP_D
			case 0xBB:
				self = .CP_E
			case 0xBC:
				self = .CP_H
			case 0xBD:
				self = .CP_L
			case 0xBE:
				self = .CP_$HL
			case 0xBF:
				self = .CP_A
			case 0xC0:
				self = .RET_NZ
			case 0xC1:
				self = .POP_BC
			case 0xC2:
				self = .JP_NZ_nn(data.read(offset))
				offset += 2
			case 0xC3:
				self = .JP_nn(data.read(offset))
				offset += 2
			case 0xC4:
				self = .CALL_NZ_nn(data.read(offset))
				offset += 2
			case 0xC5:
				self = .PUSH_BC
			case 0xC6:
				self = .ADD_A_n(data.read(offset))
				offset += 1
			case 0xC7:
				self = .RST_0
			case 0xC8:
				self = .RET_Z
			case 0xC9:
				self = .RET
			case 0xCA:
				self = .JP_Z_nn(data.read(offset))
				offset += 2
			case 0xCB:
				self = .CB(BitInstruction(from: data, offset: &offset))
			case 0xCC:
				self = .CALL_Z_nn(data.read(offset))
				offset += 2
			case 0xCD:
				self = .CALL_nn(data.read(offset))
				offset += 2
			case 0xCE:
				self = .ADC_A_n(data.read(offset))
				offset += 1
			case 0xCF:
				self = .RST_8
			case 0xD0:
				self = .RET_NC
			case 0xD1:
				self = .POP_DE
			case 0xD2:
				self = .JP_NC_nn(data.read(offset))
				offset += 2
			case 0xD3:
				self = .OUT_$n_A(data.read(offset))
				offset += 1
			case 0xD4:
				self = .CALL_NC_nn(data.read(offset))
				offset += 2
			case 0xD5:
				self = .PUSH_DE
			case 0xD6:
				self = .SUB_n(data.read(offset))
				offset += 1
			case 0xD7:
				self = .RST_10
			case 0xD8:
				self = .RET_C
			case 0xD9:
				self = .EXX
			case 0xDA:
				self = .JP_C_nn(data.read(offset))
				offset += 2
			case 0xDB:
				self = .IN_A_$n(data.read(offset))
				offset += 1
			case 0xDC:
				self = .CALL_C_nn(data.read(offset))
				offset += 2
			case 0xDD:
				self = .DD(IXInstruction(from: data, offset: &offset))
			case 0xDE:
				self = .SBC_A_n(data.read(offset))
				offset += 1
			case 0xDF:
				self = .RST_18
			case 0xE0:
				self = .RET_PO
			case 0xE1:
				self = .POP_HL
			case 0xE2:
				self = .JP_PO_nn(data.read(offset))
				offset += 2
			case 0xE3:
				self = .EX_$SP_HL
			case 0xE4:
				self = .CALL_PO_nn(data.read(offset))
				offset += 2
			case 0xE5:
				self = .PUSH_HL
			case 0xE6:
				self = .AND_n(data.read(offset))
				offset += 1
			case 0xE7:
				self = .RST_20
			case 0xE8:
				self = .RET_PE
			case 0xE9:
				self = .JP_$HL
			case 0xEA:
				self = .JP_PE_nn(data.read(offset))
				offset += 2
			case 0xEB:
				self = .EX_DE_HL
			case 0xEC:
				self = .CALL_PE_nn(data.read(offset))
				offset += 2
			case 0xED:
				self = .ED(ExtendedInstruction(from: data, offset: &offset))
			case 0xEE:
				self = .XOR_n(data.read(offset))
				offset += 1
			case 0xEF:
				self = .RST_28
			case 0xF0:
				self = .RET_P
			case 0xF1:
				self = .POP_AF
			case 0xF2:
				self = .JP_P_nn(data.read(offset))
				offset += 2
			case 0xF3:
				self = .DI
			case 0xF4:
				self = .CALL_P_nn(data.read(offset))
				offset += 2
			case 0xF5:
				self = .PUSH_AF
			case 0xF6:
				self = .OR_n(data.read(offset))
				offset += 1
			case 0xF7:
				self = .RST_30
			case 0xF8:
				self = .RET_M
			case 0xF9:
				self = .LD_SP_HL
			case 0xFA:
				self = .JP_M_nn(data.read(offset))
				offset += 2
			case 0xFB:
				self = .EI
			case 0xFC:
				self = .CALL_M_nn(data.read(offset))
				offset += 2
			case 0xFD:
				self = .FD(IYInstruction(from: data, offset: &offset))
			case 0xFE:
				self = .CP_n(data.read(offset))
				offset += 1
			case 0xFF:
				self = .RST_38
			default:
				//assertionFailure("Unexpected byte")
				self = .NOP
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .NOP:
				return [0x00]
			case .LD_BC_nn(let immediate):
				return [0x01, immediate.high, immediate.low]
			case .LD_$BC_A:
				return [0x02]
			case .INC_BC:
				return [0x03]
			case .INC_B:
				return [0x04]
			case .DEC_B:
				return [0x05]
			case .LD_B_n(let immediate):
				return [0x06, immediate]
			case .RLCA:
				return [0x07]
			case .EX_AF_AF₁:
				return [0x08]
			case .ADD_HL_BC:
				return [0x09]
			case .LD_A_$BC:
				return [0x0A]
			case .DEC_BC:
				return [0x0B]
			case .INC_C:
				return [0x0C]
			case .DEC_C:
				return [0x0D]
			case .LD_C_n(let immediate):
				return [0x0E, immediate]
			case .RRCA:
				return [0x0F]
			case .DJNZ_e(let offset):
				return [0x10] + offset.bytes
			case .LD_DE_nn(let immediate):
				return [0x11, immediate.high, immediate.low]
			case .LD_$DE_A:
				return [0x12]
			case .INC_DE:
				return [0x13]
			case .INC_D:
				return [0x14]
			case .DEC_D:
				return [0x15]
			case .LD_D_n(let immediate):
				return [0x16, immediate]
			case .RLA:
				return [0x17]
			case .JR_e(let offset):
				return [0x18] + offset.bytes
			case .ADD_HL_DE:
				return [0x19]
			case .LD_A_$DE:
				return [0x1A]
			case .DEC_DE:
				return [0x1B]
			case .INC_E:
				return [0x1C]
			case .DEC_E:
				return [0x1D]
			case .LD_E_n(let immediate):
				return [0x1E, immediate]
			case .RRA:
				return [0x1F]
			case .JR_NZ_e(let offset):
				return [0x20] + offset.bytes
			case .LD_HL_nn(let immediate):
				return [0x21, immediate.high, immediate.low]
			case .LD_$nn_HL(let address):
				return [0x22, address.high, address.low]
			case .INC_HL:
				return [0x23]
			case .INC_H:
				return [0x24]
			case .DEC_H:
				return [0x25]
			case .LD_H_n(let immediate):
				return [0x26, immediate]
			case .DAA:
				return [0x27]
			case .JR_Z_e(let offset):
				return [0x28] + offset.bytes
			case .ADD_HL_HL:
				return [0x29]
			case .LD_HL_$nn(let address):
				return [0x2A, address.high, address.low]
			case .DEC_HL:
				return [0x2B]
			case .INC_L:
				return [0x2C]
			case .DEC_L:
				return [0x2D]
			case .LD_L_n(let immediate):
				return [0x2E, immediate]
			case .CPL:
				return [0x2F]
			case .JR_NC_e(let offset):
				return [0x30] + offset.bytes
			case .LD_SP_nn(let immediate):
				return [0x31, immediate.high, immediate.low]
			case .LD_$nn_A(let address):
				return [0x32, address.high, address.low]
			case .INC_SP:
				return [0x33]
			case .INC_$HL:
				return [0x34]
			case .DEC_$HL:
				return [0x35]
			case .LD_$HL_n(let immediate):
				return [0x36, immediate]
			case .SCF:
				return [0x37]
			case .JR_C_e(let offset):
				return [0x38] + offset.bytes
			case .ADD_HL_SP:
				return [0x39]
			case .LD_A_$nn(let address):
				return [0x3A, address.high, address.low]
			case .DEC_SP:
				return [0x3B]
			case .INC_A:
				return [0x3C]
			case .DEC_A:
				return [0x3D]
			case .LD_A_n(let immediate):
				return [0x3E, immediate]
			case .CCF:
				return [0x3F]
			case .LD_B_B:
				return [0x40]
			case .LD_B_C:
				return [0x41]
			case .LD_B_D:
				return [0x42]
			case .LD_B_E:
				return [0x43]
			case .LD_B_H:
				return [0x44]
			case .LD_B_L:
				return [0x45]
			case .LD_B_$HL:
				return [0x46]
			case .LD_B_A:
				return [0x47]
			case .LD_C_B:
				return [0x48]
			case .LD_C_C:
				return [0x49]
			case .LD_C_D:
				return [0x4A]
			case .LD_C_E:
				return [0x4B]
			case .LD_C_H:
				return [0x4C]
			case .LD_C_L:
				return [0x4D]
			case .LD_C_$HL:
				return [0x4E]
			case .LD_C_A:
				return [0x4F]
			case .LD_D_B:
				return [0x50]
			case .LD_D_C:
				return [0x51]
			case .LD_D_D:
				return [0x52]
			case .LD_D_E:
				return [0x53]
			case .LD_D_H:
				return [0x54]
			case .LD_D_L:
				return [0x55]
			case .LD_D_$HL:
				return [0x56]
			case .LD_D_A:
				return [0x57]
			case .LD_E_B:
				return [0x58]
			case .LD_E_C:
				return [0x59]
			case .LD_E_D:
				return [0x5A]
			case .LD_E_E:
				return [0x5B]
			case .LD_E_H:
				return [0x5C]
			case .LD_E_L:
				return [0x5D]
			case .LD_E_$HL:
				return [0x5E]
			case .LD_E_A:
				return [0x5F]
			case .LD_H_B:
				return [0x60]
			case .LD_H_C:
				return [0x61]
			case .LD_H_D:
				return [0x62]
			case .LD_H_E:
				return [0x63]
			case .LD_H_H:
				return [0x64]
			case .LD_H_L:
				return [0x65]
			case .LD_H_$HL:
				return [0x66]
			case .LD_H_A:
				return [0x67]
			case .LD_L_B:
				return [0x68]
			case .LD_L_C:
				return [0x69]
			case .LD_L_D:
				return [0x6A]
			case .LD_L_E:
				return [0x6B]
			case .LD_L_H:
				return [0x6C]
			case .LD_L_L:
				return [0x6D]
			case .LD_L_$HL:
				return [0x6E]
			case .LD_L_A:
				return [0x6F]
			case .LD_$HL_B:
				return [0x70]
			case .LD_$HL_C:
				return [0x71]
			case .LD_$HL_D:
				return [0x72]
			case .LD_$HL_E:
				return [0x73]
			case .LD_$HL_H:
				return [0x74]
			case .LD_$HL_L:
				return [0x75]
			case .HALT:
				return [0x76]
			case .LD_$HL_A:
				return [0x77]
			case .LD_A_B:
				return [0x78]
			case .LD_A_C:
				return [0x79]
			case .LD_A_D:
				return [0x7A]
			case .LD_A_E:
				return [0x7B]
			case .LD_A_H:
				return [0x7C]
			case .LD_A_L:
				return [0x7D]
			case .LD_A_$HL:
				return [0x7E]
			case .LD_A_A:
				return [0x7F]
			case .ADD_A_B:
				return [0x80]
			case .ADD_A_C:
				return [0x81]
			case .ADD_A_D:
				return [0x82]
			case .ADD_A_E:
				return [0x83]
			case .ADD_A_H:
				return [0x84]
			case .ADD_A_L:
				return [0x85]
			case .ADD_A_$HL:
				return [0x86]
			case .ADD_A_A:
				return [0x87]
			case .ADC_A_B:
				return [0x88]
			case .ADC_A_C:
				return [0x89]
			case .ADC_A_D:
				return [0x8A]
			case .ADC_A_E:
				return [0x8B]
			case .ADC_A_H:
				return [0x8C]
			case .ADC_A_L:
				return [0x8D]
			case .ADC_A_$HL:
				return [0x8E]
			case .ADC_A_A:
				return [0x8F]
			case .SUB_B:
				return [0x90]
			case .SUB_C:
				return [0x91]
			case .SUB_D:
				return [0x92]
			case .SUB_E:
				return [0x93]
			case .SUB_H:
				return [0x94]
			case .SUB_L:
				return [0x95]
			case .SUB_$HL:
				return [0x96]
			case .SUB_A:
				return [0x97]
			case .SBC_A_B:
				return [0x98]
			case .SBC_A_C:
				return [0x99]
			case .SBC_A_D:
				return [0x9A]
			case .SBC_A_E:
				return [0x9B]
			case .SBC_A_H:
				return [0x9C]
			case .SBC_A_L:
				return [0x9D]
			case .SBC_A_$HL:
				return [0x9E]
			case .SBC_A_A:
				return [0x9F]
			case .AND_B:
				return [0xA0]
			case .AND_C:
				return [0xA1]
			case .AND_D:
				return [0xA2]
			case .AND_E:
				return [0xA3]
			case .AND_H:
				return [0xA4]
			case .AND_L:
				return [0xA5]
			case .AND_$HL:
				return [0xA6]
			case .AND_A:
				return [0xA7]
			case .XOR_B:
				return [0xA8]
			case .XOR_C:
				return [0xA9]
			case .XOR_D:
				return [0xAA]
			case .XOR_E:
				return [0xAB]
			case .XOR_H:
				return [0xAC]
			case .XOR_L:
				return [0xAD]
			case .XOR_$HL:
				return [0xAE]
			case .XOR_A:
				return [0xAF]
			case .OR_B:
				return [0xB0]
			case .OR_C:
				return [0xB1]
			case .OR_D:
				return [0xB2]
			case .OR_E:
				return [0xB3]
			case .OR_H:
				return [0xB4]
			case .OR_L:
				return [0xB5]
			case .OR_$HL:
				return [0xB6]
			case .OR_A:
				return [0xB7]
			case .CP_B:
				return [0xB8]
			case .CP_C:
				return [0xB9]
			case .CP_D:
				return [0xBA]
			case .CP_E:
				return [0xBB]
			case .CP_H:
				return [0xBC]
			case .CP_L:
				return [0xBD]
			case .CP_$HL:
				return [0xBE]
			case .CP_A:
				return [0xBF]
			case .RET_NZ:
				return [0xC0]
			case .POP_BC:
				return [0xC1]
			case .JP_NZ_nn(let address):
				return [0xC2, address.high, address.low]
			case .JP_nn(let address):
				return [0xC3, address.high, address.low]
			case .CALL_NZ_nn(let address):
				return [0xC4, address.high, address.low]
			case .PUSH_BC:
				return [0xC5]
			case .ADD_A_n(let immediate):
				return [0xC6, immediate]
			case .RST_0:
				return [0xC7]
			case .RET_Z:
				return [0xC8]
			case .RET:
				return [0xC9]
			case .JP_Z_nn(let address):
				return [0xCA, address.high, address.low]
			case .CB(let instruction):
				return [0xCB] + instruction.bytes
			case .CALL_Z_nn(let address):
				return [0xCC, address.high, address.low]
			case .CALL_nn(let address):
				return [0xCD, address.high, address.low]
			case .ADC_A_n(let immediate):
				return [0xCE, immediate]
			case .RST_8:
				return [0xCF]
			case .RET_NC:
				return [0xD0]
			case .POP_DE:
				return [0xD1]
			case .JP_NC_nn(let address):
				return [0xD2, address.high, address.low]
			case .OUT_$n_A(let port):
				return [0xD3, port]
			case .CALL_NC_nn(let address):
				return [0xD4, address.high, address.low]
			case .PUSH_DE:
				return [0xD5]
			case .SUB_n(let immediate):
				return [0xD6, immediate]
			case .RST_10:
				return [0xD7]
			case .RET_C:
				return [0xD8]
			case .EXX:
				return [0xD9]
			case .JP_C_nn(let address):
				return [0xDA, address.high, address.low]
			case .IN_A_$n(let port):
				return [0xDB, port]
			case .CALL_C_nn(let address):
				return [0xDC, address.high, address.low]
			case .DD(let instruction):
				return [0xDD] + instruction.bytes
			case .SBC_A_n(let immediate):
				return [0xDE, immediate]
			case .RST_18:
				return [0xDF]
			case .RET_PO:
				return [0xE0]
			case .POP_HL:
				return [0xE1]
			case .JP_PO_nn(let address):
				return [0xE2, address.high, address.low]
			case .EX_$SP_HL:
				return [0xE3]
			case .CALL_PO_nn(let address):
				return [0xE4, address.high, address.low]
			case .PUSH_HL:
				return [0xE5]
			case .AND_n(let immediate):
				return [0xE6, immediate]
			case .RST_20:
				return [0xE7]
			case .RET_PE:
				return [0xE8]
			case .JP_$HL:
				return [0xE9]
			case .JP_PE_nn(let address):
				return [0xEA, address.high, address.low]
			case .EX_DE_HL:
				return [0xEB]
			case .CALL_PE_nn(let address):
				return [0xEC, address.high, address.low]
			case .ED(let instruction):
				return [0xED] + instruction.bytes
			case .XOR_n(let immediate):
				return [0xEE, immediate]
			case .RST_28:
				return [0xEF]
			case .RET_P:
				return [0xF0]
			case .POP_AF:
				return [0xF1]
			case .JP_P_nn(let address):
				return [0xF2, address.high, address.low]
			case .DI:
				return [0xF3]
			case .CALL_P_nn(let address):
				return [0xF4, address.high, address.low]
			case .PUSH_AF:
				return [0xF5]
			case .OR_n(let immediate):
				return [0xF6, immediate]
			case .RST_30:
				return [0xF7]
			case .RET_M:
				return [0xF8]
			case .LD_SP_HL:
				return [0xF9]
			case .JP_M_nn(let address):
				return [0xFA, address.high, address.low]
			case .EI:
				return [0xFB]
			case .CALL_M_nn(let address):
				return [0xFC, address.high, address.low]
			case .FD(let instruction):
				return [0xFD] + instruction.bytes
			case .CP_n(let immediate):
				return [0xFE, immediate]
			case .RST_38:
				return [0xFF]
			case .unknown(let byte):
				return [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension Instruction: Disassembled {
	public typealias DisassembledOutput = String
	
	public var disassembled: String {
		get throws {
			switch self {
				case .NOP:
					return "NOP"
				case .LD_BC_nn(let immediate):
					return "LD BC,\(String(format:"0x%02X", immediate))"
				case .LD_$BC_A:
					return "LD (BC),A"
				case .INC_BC:
					return "INC BC"
				case .INC_B:
					return "INC B"
				case .DEC_B:
					return "DEC B"
				case .LD_B_n(let immediate):
					return "LD B,\(String(format:"0x%02X", immediate))"
				case .RLCA:
					return "RLCA"
				case .EX_AF_AF₁:
					return "EX AF,AF'"
				case .ADD_HL_BC:
					return "ADD HL,BC"
				case .LD_A_$BC:
					return "LD A,(BC)"
				case .DEC_BC:
					return "DEC BC"
				case .INC_C:
					return "INC C"
				case .DEC_C:
					return "DEC C"
				case .LD_C_n(let immediate):
					return "LD C,\(String(format:"0x%02X", immediate))"
				case .RRCA:
					return "RRCA"
				case .DJNZ_e(let offset):
					return "DJNZ \(String(format:"0x%02X", offset))"
				case .LD_DE_nn(let immediate):
					return "LD DE,\(String(format:"0x%02X", immediate))"
				case .LD_$DE_A:
					return "LD (DE),A"
				case .INC_DE:
					return "INC DE"
				case .INC_D:
					return "INC D"
				case .DEC_D:
					return "DEC D"
				case .LD_D_n(let immediate):
					return "LD D,\(String(format:"0x%02X", immediate))"
				case .RLA:
					return "RLA"
				case .JR_e(let offset):
					return "JR \(String(format:"0x%02X", offset))"
				case .ADD_HL_DE:
					return "ADD HL,DE"
				case .LD_A_$DE:
					return "LD A,(DE)"
				case .DEC_DE:
					return "DEC DE"
				case .INC_E:
					return "INC E"
				case .DEC_E:
					return "DEC E"
				case .LD_E_n(let immediate):
					return "LD E,\(String(format:"0x%02X", immediate))"
				case .RRA:
					return "RRA"
				case .JR_NZ_e(let offset):
					return "JR NZ,\(String(format:"0x%02X", offset))"
				case .LD_HL_nn(let immediate):
					return "LD HL,\(String(format:"0x%02X", immediate))"
				case .LD_$nn_HL(let address):
					return "LD (\(String(format:"0x%02X", address))),HL"
				case .INC_HL:
					return "INC HL"
				case .INC_H:
					return "INC H"
				case .DEC_H:
					return "DEC H"
				case .LD_H_n(let immediate):
					return "LD H,\(String(format:"0x%02X", immediate))"
				case .DAA:
					return "DAA"
				case .JR_Z_e(let offset):
					return "JR Z,\(String(format:"0x%02X", offset))"
				case .ADD_HL_HL:
					return "ADD HL,HL"
				case .LD_HL_$nn(let address):
					return "LD HL,(\(String(format:"0x%02X", address)))"
				case .DEC_HL:
					return "DEC HL"
				case .INC_L:
					return "INC L"
				case .DEC_L:
					return "DEC L"
				case .LD_L_n(let immediate):
					return "LD L,\(String(format:"0x%02X", immediate))"
				case .CPL:
					return "CPL"
				case .JR_NC_e(let offset):
					return "JR NC,\(String(format:"0x%02X", offset))"
				case .LD_SP_nn(let immediate):
					return "LD SP,\(String(format:"0x%02X", immediate))"
				case .LD_$nn_A(let address):
					return "LD (\(String(format:"0x%02X", address))),A"
				case .INC_SP:
					return "INC SP"
				case .INC_$HL:
					return "INC (HL)"
				case .DEC_$HL:
					return "DEC (HL)"
				case .LD_$HL_n(let immediate):
					return "LD (HL),\(String(format:"0x%02X", immediate))"
				case .SCF:
					return "SCF"
				case .JR_C_e(let offset):
					return "JR C,\(String(format:"0x%02X", offset))"
				case .ADD_HL_SP:
					return "ADD HL,SP"
				case .LD_A_$nn(let address):
					return "LD A,(\(String(format:"0x%02X", address)))"
				case .DEC_SP:
					return "DEC SP"
				case .INC_A:
					return "INC A"
				case .DEC_A:
					return "DEC A"
				case .LD_A_n(let immediate):
					return "LD A,\(String(format:"0x%02X", immediate))"
				case .CCF:
					return "CCF"
				case .LD_B_B:
					return "LD B,B"
				case .LD_B_C:
					return "LD B,C"
				case .LD_B_D:
					return "LD B,D"
				case .LD_B_E:
					return "LD B,E"
				case .LD_B_H:
					return "LD B,H"
				case .LD_B_L:
					return "LD B,L"
				case .LD_B_$HL:
					return "LD B,(HL)"
				case .LD_B_A:
					return "LD B,A"
				case .LD_C_B:
					return "LD C,B"
				case .LD_C_C:
					return "LD C,C"
				case .LD_C_D:
					return "LD C,D"
				case .LD_C_E:
					return "LD C,E"
				case .LD_C_H:
					return "LD C,H"
				case .LD_C_L:
					return "LD C,L"
				case .LD_C_$HL:
					return "LD C,(HL)"
				case .LD_C_A:
					return "LD C,A"
				case .LD_D_B:
					return "LD D,B"
				case .LD_D_C:
					return "LD D,C"
				case .LD_D_D:
					return "LD D,D"
				case .LD_D_E:
					return "LD D,E"
				case .LD_D_H:
					return "LD D,H"
				case .LD_D_L:
					return "LD D,L"
				case .LD_D_$HL:
					return "LD D,(HL)"
				case .LD_D_A:
					return "LD D,A"
				case .LD_E_B:
					return "LD E,B"
				case .LD_E_C:
					return "LD E,C"
				case .LD_E_D:
					return "LD E,D"
				case .LD_E_E:
					return "LD E,E"
				case .LD_E_H:
					return "LD E,H"
				case .LD_E_L:
					return "LD E,L"
				case .LD_E_$HL:
					return "LD E,(HL)"
				case .LD_E_A:
					return "LD E,A"
				case .LD_H_B:
					return "LD H,B"
				case .LD_H_C:
					return "LD H,C"
				case .LD_H_D:
					return "LD H,D"
				case .LD_H_E:
					return "LD H,E"
				case .LD_H_H:
					return "LD H,H"
				case .LD_H_L:
					return "LD H,L"
				case .LD_H_$HL:
					return "LD H,(HL)"
				case .LD_H_A:
					return "LD H,A"
				case .LD_L_B:
					return "LD L,B"
				case .LD_L_C:
					return "LD L,C"
				case .LD_L_D:
					return "LD L,D"
				case .LD_L_E:
					return "LD L,E"
				case .LD_L_H:
					return "LD L,H"
				case .LD_L_L:
					return "LD L,L"
				case .LD_L_$HL:
					return "LD L,(HL)"
				case .LD_L_A:
					return "LD L,A"
				case .LD_$HL_B:
					return "LD (HL),B"
				case .LD_$HL_C:
					return "LD (HL),C"
				case .LD_$HL_D:
					return "LD (HL),D"
				case .LD_$HL_E:
					return "LD (HL),E"
				case .LD_$HL_H:
					return "LD (HL),H"
				case .LD_$HL_L:
					return "LD (HL),L"
				case .HALT:
					return "HALT"
				case .LD_$HL_A:
					return "LD (HL),A"
				case .LD_A_B:
					return "LD A,B"
				case .LD_A_C:
					return "LD A,C"
				case .LD_A_D:
					return "LD A,D"
				case .LD_A_E:
					return "LD A,E"
				case .LD_A_H:
					return "LD A,H"
				case .LD_A_L:
					return "LD A,L"
				case .LD_A_$HL:
					return "LD A,(HL)"
				case .LD_A_A:
					return "LD A,A"
				case .ADD_A_B:
					return "ADD A,B"
				case .ADD_A_C:
					return "ADD A,C"
				case .ADD_A_D:
					return "ADD A,D"
				case .ADD_A_E:
					return "ADD A,E"
				case .ADD_A_H:
					return "ADD A,H"
				case .ADD_A_L:
					return "ADD A,L"
				case .ADD_A_$HL:
					return "ADD A,(HL)"
				case .ADD_A_A:
					return "ADD A,A"
				case .ADC_A_B:
					return "ADC A,B"
				case .ADC_A_C:
					return "ADC A,C"
				case .ADC_A_D:
					return "ADC A,D"
				case .ADC_A_E:
					return "ADC A,E"
				case .ADC_A_H:
					return "ADC A,H"
				case .ADC_A_L:
					return "ADC A,L"
				case .ADC_A_$HL:
					return "ADC A,(HL)"
				case .ADC_A_A:
					return "ADC A,A"
				case .SUB_B:
					return "SUB B"
				case .SUB_C:
					return "SUB C"
				case .SUB_D:
					return "SUB D"
				case .SUB_E:
					return "SUB E"
				case .SUB_H:
					return "SUB H"
				case .SUB_L:
					return "SUB L"
				case .SUB_$HL:
					return "SUB (HL)"
				case .SUB_A:
					return "SUB A"
				case .SBC_A_B:
					return "SBC A,B"
				case .SBC_A_C:
					return "SBC A,C"
				case .SBC_A_D:
					return "SBC A,D"
				case .SBC_A_E:
					return "SBC A,E"
				case .SBC_A_H:
					return "SBC A,H"
				case .SBC_A_L:
					return "SBC A,L"
				case .SBC_A_$HL:
					return "SBC A,(HL)"
				case .SBC_A_A:
					return "SBC A,A"
				case .AND_B:
					return "AND B"
				case .AND_C:
					return "AND C"
				case .AND_D:
					return "AND D"
				case .AND_E:
					return "AND E"
				case .AND_H:
					return "AND H"
				case .AND_L:
					return "AND L"
				case .AND_$HL:
					return "AND (HL)"
				case .AND_A:
					return "AND A"
				case .XOR_B:
					return "XOR B"
				case .XOR_C:
					return "XOR C"
				case .XOR_D:
					return "XOR D"
				case .XOR_E:
					return "XOR E"
				case .XOR_H:
					return "XOR H"
				case .XOR_L:
					return "XOR L"
				case .XOR_$HL:
					return "XOR (HL)"
				case .XOR_A:
					return "XOR A"
				case .OR_B:
					return "OR B"
				case .OR_C:
					return "OR C"
				case .OR_D:
					return "OR D"
				case .OR_E:
					return "OR E"
				case .OR_H:
					return "OR H"
				case .OR_L:
					return "OR L"
				case .OR_$HL:
					return "OR (HL)"
				case .OR_A:
					return "OR A"
				case .CP_B:
					return "CP B"
				case .CP_C:
					return "CP C"
				case .CP_D:
					return "CP D"
				case .CP_E:
					return "CP E"
				case .CP_H:
					return "CP H"
				case .CP_L:
					return "CP L"
				case .CP_$HL:
					return "CP (HL)"
				case .CP_A:
					return "CP A"
				case .RET_NZ:
					return "RET NZ"
				case .POP_BC:
					return "POP BC"
				case .JP_NZ_nn(let address):
					return "JP NZ,\(String(format:"0x%02X", address))"
				case .JP_nn(let address):
					return "JP \(String(format:"0x%02X", address))"
				case .CALL_NZ_nn(let address):
					return "CALL NZ,\(String(format:"0x%02X", address))"
				case .PUSH_BC:
					return "PUSH BC"
				case .ADD_A_n(let immediate):
					return "ADD A,\(String(format:"0x%02X", immediate))"
				case .RST_0:
					return "RST 0"
				case .RET_Z:
					return "RET Z"
				case .RET:
					return "RET"
				case .JP_Z_nn(let address):
					return "JP Z,\(String(format:"0x%02X", address))"
				case .CB(let instruction):
					return try "CB" + " " + instruction.disassembled
				case .CALL_Z_nn(let address):
					return "CALL Z,\(String(format:"0x%02X", address))"
				case .CALL_nn(let address):
					return "CALL \(String(format:"0x%02X", address))"
				case .ADC_A_n(let immediate):
					return "ADC A,\(String(format:"0x%02X", immediate))"
				case .RST_8:
					return "RST 8"
				case .RET_NC:
					return "RET NC"
				case .POP_DE:
					return "POP DE"
				case .JP_NC_nn(let address):
					return "JP NC,\(String(format:"0x%02X", address))"
				case .OUT_$n_A(let port):
					return "OUT (\(String(format:"0x%02X", port))),A"
				case .CALL_NC_nn(let address):
					return "CALL NC,\(String(format:"0x%02X", address))"
				case .PUSH_DE:
					return "PUSH DE"
				case .SUB_n(let immediate):
					return "SUB \(String(format:"0x%02X", immediate))"
				case .RST_10:
					return "RST 10"
				case .RET_C:
					return "RET C"
				case .EXX:
					return "EXX"
				case .JP_C_nn(let address):
					return "JP C,\(String(format:"0x%02X", address))"
				case .IN_A_$n(let port):
					return "IN A,(\(String(format:"0x%02X", port)))"
				case .CALL_C_nn(let address):
					return "CALL C,\(String(format:"0x%02X", address))"
				case .DD(let instruction):
					return try "DD" + " " + instruction.disassembled
				case .SBC_A_n(let immediate):
					return "SBC A,\(String(format:"0x%02X", immediate))"
				case .RST_18:
					return "RST 18"
				case .RET_PO:
					return "RET PO"
				case .POP_HL:
					return "POP HL"
				case .JP_PO_nn(let address):
					return "JP PO,\(String(format:"0x%02X", address))"
				case .EX_$SP_HL:
					return "EX (SP),HL"
				case .CALL_PO_nn(let address):
					return "CALL PO,\(String(format:"0x%02X", address))"
				case .PUSH_HL:
					return "PUSH HL"
				case .AND_n(let immediate):
					return "AND \(String(format:"0x%02X", immediate))"
				case .RST_20:
					return "RST 20"
				case .RET_PE:
					return "RET PE"
				case .JP_$HL:
					return "JP (HL)"
				case .JP_PE_nn(let address):
					return "JP PE,\(String(format:"0x%02X", address))"
				case .EX_DE_HL:
					return "EX DE,HL"
				case .CALL_PE_nn(let address):
					return "CALL PE,\(String(format:"0x%02X", address))"
				case .ED(let instruction):
					return try "ED" + " " + instruction.disassembled
				case .XOR_n(let immediate):
					return "XOR \(String(format:"0x%02X", immediate))"
				case .RST_28:
					return "RST 28"
				case .RET_P:
					return "RET P"
				case .POP_AF:
					return "POP AF"
				case .JP_P_nn(let address):
					return "JP P,\(String(format:"0x%02X", address))"
				case .DI:
					return "DI"
				case .CALL_P_nn(let address):
					return "CALL P,\(String(format:"0x%02X", address))"
				case .PUSH_AF:
					return "PUSH AF"
				case .OR_n(let immediate):
					return "OR \(String(format:"0x%02X", immediate))"
				case .RST_30:
					return "RST 30"
				case .RET_M:
					return "RET M"
				case .LD_SP_HL:
					return "LD SP,HL"
				case .JP_M_nn(let address):
					return "JP M,\(String(format:"0x%02X", address))"
				case .EI:
					return "EI"
				case .CALL_M_nn(let address):
					return "CALL M,\(String(format:"0x%02X", address))"
				case .FD(let instruction):
					return try "FD" + " " + instruction.disassembled
				case .CP_n(let immediate):
					return "CP \(String(format:"0x%02X", immediate))"
				case .RST_38:
					return "RST 38"
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
		}
	}
}

extension Instruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x00:
				self = .NOP
			case 0x01:
				self = .LD_BC_nn(try unpacker.unpack(UInt16.self))
			case 0x02:
				self = .LD_$BC_A
			case 0x03:
				self = .INC_BC
			case 0x04:
				self = .INC_B
			case 0x05:
				self = .DEC_B
			case 0x06:
				self = .LD_B_n(try unpacker.unpack(UInt8.self))
			case 0x07:
				self = .RLCA
			case 0x08:
				self = .EX_AF_AF₁
			case 0x09:
				self = .ADD_HL_BC
			case 0x0A:
				self = .LD_A_$BC
			case 0x0B:
				self = .DEC_BC
			case 0x0C:
				self = .INC_C
			case 0x0D:
				self = .DEC_C
			case 0x0E:
				self = .LD_C_n(try unpacker.unpack(UInt8.self))
			case 0x0F:
				self = .RRCA
			case 0x10:
				self = .DJNZ_e(try unpacker.unpack(Int8.self))
			case 0x11:
				self = .LD_DE_nn(try unpacker.unpack(UInt16.self))
			case 0x12:
				self = .LD_$DE_A
			case 0x13:
				self = .INC_DE
			case 0x14:
				self = .INC_D
			case 0x15:
				self = .DEC_D
			case 0x16:
				self = .LD_D_n(try unpacker.unpack(UInt8.self))
			case 0x17:
				self = .RLA
			case 0x18:
				self = .JR_e(try unpacker.unpack(Int8.self))
			case 0x19:
				self = .ADD_HL_DE
			case 0x1A:
				self = .LD_A_$DE
			case 0x1B:
				self = .DEC_DE
			case 0x1C:
				self = .INC_E
			case 0x1D:
				self = .DEC_E
			case 0x1E:
				self = .LD_E_n(try unpacker.unpack(UInt8.self))
			case 0x1F:
				self = .RRA
			case 0x20:
				self = .JR_NZ_e(try unpacker.unpack(Int8.self))
			case 0x21:
				self = .LD_HL_nn(try unpacker.unpack(UInt16.self))
			case 0x22:
				self = .LD_$nn_HL(try unpacker.unpack(UInt16.self))
			case 0x23:
				self = .INC_HL
			case 0x24:
				self = .INC_H
			case 0x25:
				self = .DEC_H
			case 0x26:
				self = .LD_H_n(try unpacker.unpack(UInt8.self))
			case 0x27:
				self = .DAA
			case 0x28:
				self = .JR_Z_e(try unpacker.unpack(Int8.self))
			case 0x29:
				self = .ADD_HL_HL
			case 0x2A:
				self = .LD_HL_$nn(try unpacker.unpack(UInt16.self))
			case 0x2B:
				self = .DEC_HL
			case 0x2C:
				self = .INC_L
			case 0x2D:
				self = .DEC_L
			case 0x2E:
				self = .LD_L_n(try unpacker.unpack(UInt8.self))
			case 0x2F:
				self = .CPL
			case 0x30:
				self = .JR_NC_e(try unpacker.unpack(Int8.self))
			case 0x31:
				self = .LD_SP_nn(try unpacker.unpack(UInt16.self))
			case 0x32:
				self = .LD_$nn_A(try unpacker.unpack(UInt16.self))
			case 0x33:
				self = .INC_SP
			case 0x34:
				self = .INC_$HL
			case 0x35:
				self = .DEC_$HL
			case 0x36:
				self = .LD_$HL_n(try unpacker.unpack(UInt8.self))
			case 0x37:
				self = .SCF
			case 0x38:
				self = .JR_C_e(try unpacker.unpack(Int8.self))
			case 0x39:
				self = .ADD_HL_SP
			case 0x3A:
				self = .LD_A_$nn(try unpacker.unpack(UInt16.self))
			case 0x3B:
				self = .DEC_SP
			case 0x3C:
				self = .INC_A
			case 0x3D:
				self = .DEC_A
			case 0x3E:
				self = .LD_A_n(try unpacker.unpack(UInt8.self))
			case 0x3F:
				self = .CCF
			case 0x40:
				self = .LD_B_B
			case 0x41:
				self = .LD_B_C
			case 0x42:
				self = .LD_B_D
			case 0x43:
				self = .LD_B_E
			case 0x44:
				self = .LD_B_H
			case 0x45:
				self = .LD_B_L
			case 0x46:
				self = .LD_B_$HL
			case 0x47:
				self = .LD_B_A
			case 0x48:
				self = .LD_C_B
			case 0x49:
				self = .LD_C_C
			case 0x4A:
				self = .LD_C_D
			case 0x4B:
				self = .LD_C_E
			case 0x4C:
				self = .LD_C_H
			case 0x4D:
				self = .LD_C_L
			case 0x4E:
				self = .LD_C_$HL
			case 0x4F:
				self = .LD_C_A
			case 0x50:
				self = .LD_D_B
			case 0x51:
				self = .LD_D_C
			case 0x52:
				self = .LD_D_D
			case 0x53:
				self = .LD_D_E
			case 0x54:
				self = .LD_D_H
			case 0x55:
				self = .LD_D_L
			case 0x56:
				self = .LD_D_$HL
			case 0x57:
				self = .LD_D_A
			case 0x58:
				self = .LD_E_B
			case 0x59:
				self = .LD_E_C
			case 0x5A:
				self = .LD_E_D
			case 0x5B:
				self = .LD_E_E
			case 0x5C:
				self = .LD_E_H
			case 0x5D:
				self = .LD_E_L
			case 0x5E:
				self = .LD_E_$HL
			case 0x5F:
				self = .LD_E_A
			case 0x60:
				self = .LD_H_B
			case 0x61:
				self = .LD_H_C
			case 0x62:
				self = .LD_H_D
			case 0x63:
				self = .LD_H_E
			case 0x64:
				self = .LD_H_H
			case 0x65:
				self = .LD_H_L
			case 0x66:
				self = .LD_H_$HL
			case 0x67:
				self = .LD_H_A
			case 0x68:
				self = .LD_L_B
			case 0x69:
				self = .LD_L_C
			case 0x6A:
				self = .LD_L_D
			case 0x6B:
				self = .LD_L_E
			case 0x6C:
				self = .LD_L_H
			case 0x6D:
				self = .LD_L_L
			case 0x6E:
				self = .LD_L_$HL
			case 0x6F:
				self = .LD_L_A
			case 0x70:
				self = .LD_$HL_B
			case 0x71:
				self = .LD_$HL_C
			case 0x72:
				self = .LD_$HL_D
			case 0x73:
				self = .LD_$HL_E
			case 0x74:
				self = .LD_$HL_H
			case 0x75:
				self = .LD_$HL_L
			case 0x76:
				self = .HALT
			case 0x77:
				self = .LD_$HL_A
			case 0x78:
				self = .LD_A_B
			case 0x79:
				self = .LD_A_C
			case 0x7A:
				self = .LD_A_D
			case 0x7B:
				self = .LD_A_E
			case 0x7C:
				self = .LD_A_H
			case 0x7D:
				self = .LD_A_L
			case 0x7E:
				self = .LD_A_$HL
			case 0x7F:
				self = .LD_A_A
			case 0x80:
				self = .ADD_A_B
			case 0x81:
				self = .ADD_A_C
			case 0x82:
				self = .ADD_A_D
			case 0x83:
				self = .ADD_A_E
			case 0x84:
				self = .ADD_A_H
			case 0x85:
				self = .ADD_A_L
			case 0x86:
				self = .ADD_A_$HL
			case 0x87:
				self = .ADD_A_A
			case 0x88:
				self = .ADC_A_B
			case 0x89:
				self = .ADC_A_C
			case 0x8A:
				self = .ADC_A_D
			case 0x8B:
				self = .ADC_A_E
			case 0x8C:
				self = .ADC_A_H
			case 0x8D:
				self = .ADC_A_L
			case 0x8E:
				self = .ADC_A_$HL
			case 0x8F:
				self = .ADC_A_A
			case 0x90:
				self = .SUB_B
			case 0x91:
				self = .SUB_C
			case 0x92:
				self = .SUB_D
			case 0x93:
				self = .SUB_E
			case 0x94:
				self = .SUB_H
			case 0x95:
				self = .SUB_L
			case 0x96:
				self = .SUB_$HL
			case 0x97:
				self = .SUB_A
			case 0x98:
				self = .SBC_A_B
			case 0x99:
				self = .SBC_A_C
			case 0x9A:
				self = .SBC_A_D
			case 0x9B:
				self = .SBC_A_E
			case 0x9C:
				self = .SBC_A_H
			case 0x9D:
				self = .SBC_A_L
			case 0x9E:
				self = .SBC_A_$HL
			case 0x9F:
				self = .SBC_A_A
			case 0xA0:
				self = .AND_B
			case 0xA1:
				self = .AND_C
			case 0xA2:
				self = .AND_D
			case 0xA3:
				self = .AND_E
			case 0xA4:
				self = .AND_H
			case 0xA5:
				self = .AND_L
			case 0xA6:
				self = .AND_$HL
			case 0xA7:
				self = .AND_A
			case 0xA8:
				self = .XOR_B
			case 0xA9:
				self = .XOR_C
			case 0xAA:
				self = .XOR_D
			case 0xAB:
				self = .XOR_E
			case 0xAC:
				self = .XOR_H
			case 0xAD:
				self = .XOR_L
			case 0xAE:
				self = .XOR_$HL
			case 0xAF:
				self = .XOR_A
			case 0xB0:
				self = .OR_B
			case 0xB1:
				self = .OR_C
			case 0xB2:
				self = .OR_D
			case 0xB3:
				self = .OR_E
			case 0xB4:
				self = .OR_H
			case 0xB5:
				self = .OR_L
			case 0xB6:
				self = .OR_$HL
			case 0xB7:
				self = .OR_A
			case 0xB8:
				self = .CP_B
			case 0xB9:
				self = .CP_C
			case 0xBA:
				self = .CP_D
			case 0xBB:
				self = .CP_E
			case 0xBC:
				self = .CP_H
			case 0xBD:
				self = .CP_L
			case 0xBE:
				self = .CP_$HL
			case 0xBF:
				self = .CP_A
			case 0xC0:
				self = .RET_NZ
			case 0xC1:
				self = .POP_BC
			case 0xC2:
				self = .JP_NZ_nn(try unpacker.unpack(UInt16.self))
			case 0xC3:
				self = .JP_nn(try unpacker.unpack(UInt16.self))
			case 0xC4:
				self = .CALL_NZ_nn(try unpacker.unpack(UInt16.self))
			case 0xC5:
				self = .PUSH_BC
			case 0xC6:
				self = .ADD_A_n(try unpacker.unpack(UInt8.self))
			case 0xC7:
				self = .RST_0
			case 0xC8:
				self = .RET_Z
			case 0xC9:
				self = .RET
			case 0xCA:
				self = .JP_Z_nn(try unpacker.unpack(UInt16.self))
			case 0xCB:
				self = .CB(try BitInstruction(from: &unpacker))
			case 0xCC:
				self = .CALL_Z_nn(try unpacker.unpack(UInt16.self))
			case 0xCD:
				self = .CALL_nn(try unpacker.unpack(UInt16.self))
			case 0xCE:
				self = .ADC_A_n(try unpacker.unpack(UInt8.self))
			case 0xCF:
				self = .RST_8
			case 0xD0:
				self = .RET_NC
			case 0xD1:
				self = .POP_DE
			case 0xD2:
				self = .JP_NC_nn(try unpacker.unpack(UInt16.self))
			case 0xD3:
				self = .OUT_$n_A(try unpacker.unpack(UInt8.self))
			case 0xD4:
				self = .CALL_NC_nn(try unpacker.unpack(UInt16.self))
			case 0xD5:
				self = .PUSH_DE
			case 0xD6:
				self = .SUB_n(try unpacker.unpack(UInt8.self))
			case 0xD7:
				self = .RST_10
			case 0xD8:
				self = .RET_C
			case 0xD9:
				self = .EXX
			case 0xDA:
				self = .JP_C_nn(try unpacker.unpack(UInt16.self))
			case 0xDB:
				self = .IN_A_$n(try unpacker.unpack(UInt8.self))
			case 0xDC:
				self = .CALL_C_nn(try unpacker.unpack(UInt16.self))
			case 0xDD:
				self = .DD(try IXInstruction(from: &unpacker))
			case 0xDE:
				self = .SBC_A_n(try unpacker.unpack(UInt8.self))
			case 0xDF:
				self = .RST_18
			case 0xE0:
				self = .RET_PO
			case 0xE1:
				self = .POP_HL
			case 0xE2:
				self = .JP_PO_nn(try unpacker.unpack(UInt16.self))
			case 0xE3:
				self = .EX_$SP_HL
			case 0xE4:
				self = .CALL_PO_nn(try unpacker.unpack(UInt16.self))
			case 0xE5:
				self = .PUSH_HL
			case 0xE6:
				self = .AND_n(try unpacker.unpack(UInt8.self))
			case 0xE7:
				self = .RST_20
			case 0xE8:
				self = .RET_PE
			case 0xE9:
				self = .JP_$HL
			case 0xEA:
				self = .JP_PE_nn(try unpacker.unpack(UInt16.self))
			case 0xEB:
				self = .EX_DE_HL
			case 0xEC:
				self = .CALL_PE_nn(try unpacker.unpack(UInt16.self))
			case 0xED:
				self = .ED(try ExtendedInstruction(from: &unpacker))
			case 0xEE:
				self = .XOR_n(try unpacker.unpack(UInt8.self))
			case 0xEF:
				self = .RST_28
			case 0xF0:
				self = .RET_P
			case 0xF1:
				self = .POP_AF
			case 0xF2:
				self = .JP_P_nn(try unpacker.unpack(UInt16.self))
			case 0xF3:
				self = .DI
			case 0xF4:
				self = .CALL_P_nn(try unpacker.unpack(UInt16.self))
			case 0xF5:
				self = .PUSH_AF
			case 0xF6:
				self = .OR_n(try unpacker.unpack(UInt8.self))
			case 0xF7:
				self = .RST_30
			case 0xF8:
				self = .RET_M
			case 0xF9:
				self = .LD_SP_HL
			case 0xFA:
				self = .JP_M_nn(try unpacker.unpack(UInt16.self))
			case 0xFB:
				self = .EI
			case 0xFC:
				self = .CALL_M_nn(try unpacker.unpack(UInt16.self))
			case 0xFD:
				self = .FD(try IYInstruction(from: &unpacker))
			case 0xFE:
				self = .CP_n(try unpacker.unpack(UInt8.self))
			case 0xFF:
				self = .RST_38
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public func pack(to packer: inout Packer) throws {
		for byte in self.bytes {
			try packer.pack(byte)
		}
	}
}

extension Instruction: Sendable {

}
