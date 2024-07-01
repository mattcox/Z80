//
//  BitInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum BitInstruction {
/// Rotate B left.
///
/// **Mnemonic**: `RLC B`
///
/// **Cycles**: ?
///
	case RLC_B

/// Rotate C left.
///
/// **Mnemonic**: `RLC C`
///
/// **Cycles**: ?
///
	case RLC_C

/// Rotate D left.
///
/// **Mnemonic**: `RLC D`
///
/// **Cycles**: ?
///
	case RLC_D

/// Rotate E left.
///
/// **Mnemonic**: `RLC E`
///
/// **Cycles**: ?
///
	case RLC_E

/// Rotate H left.
///
/// **Mnemonic**: `RLC H`
///
/// **Cycles**: ?
///
	case RLC_H

/// Rotate L left.
///
/// **Mnemonic**: `RLC L`
///
/// **Cycles**: ?
///
	case RLC_L

/// Rotate value at memory HL left.
///
/// **Mnemonic**: `RLC (HL)`
///
/// **Cycles**: ?
///
	case RLC_$HL

/// Rotate A left.
///
/// **Mnemonic**: `RLC A`
///
/// **Cycles**: ?
///
	case RLC_A

/// Rotate B right.
///
/// **Mnemonic**: `RRC B`
///
/// **Cycles**: ?
///
	case RRC_B

/// Rotate C right.
///
/// **Mnemonic**: `RRC C`
///
/// **Cycles**: ?
///
	case RRC_C

/// Rotate D right.
///
/// **Mnemonic**: `RRC D`
///
/// **Cycles**: ?
///
	case RRC_D

/// Rotate E right.
///
/// **Mnemonic**: `RRC E`
///
/// **Cycles**: ?
///
	case RRC_E

/// Rotate H right.
///
/// **Mnemonic**: `RRC H`
///
/// **Cycles**: ?
///
	case RRC_H

/// Rotate L right.
///
/// **Mnemonic**: `RRC L`
///
/// **Cycles**: ?
///
	case RRC_L

/// Rotate value at memory HL right.
///
/// **Mnemonic**: `RRC (HL)`
///
/// **Cycles**: ?
///
	case RRC_$HL

/// Rotate A right.
///
/// **Mnemonic**: `RRC A`
///
/// **Cycles**: ?
///
	case RRC_A

/// Rotate B left through carry.
///
/// **Mnemonic**: `RL B`
///
/// **Cycles**: ?
///
	case RL_B

/// Rotate C left through carry.
///
/// **Mnemonic**: `RL C`
///
/// **Cycles**: ?
///
	case RL_C

/// Rotate D left through carry.
///
/// **Mnemonic**: `RL D`
///
/// **Cycles**: ?
///
	case RL_D

/// Rotate E left through carry.
///
/// **Mnemonic**: `RL E`
///
/// **Cycles**: ?
///
	case RL_E

/// Rotate H left through carry.
///
/// **Mnemonic**: `RL H`
///
/// **Cycles**: ?
///
	case RL_H

/// Rotate L left through carry.
///
/// **Mnemonic**: `RL L`
///
/// **Cycles**: ?
///
	case RL_L

/// Rotate value at memory HL left through carry.
///
/// **Mnemonic**: `RL (HL)`
///
/// **Cycles**: ?
///
	case RL_$HL

/// Rotate A left through carry.
///
/// **Mnemonic**: `RL A`
///
/// **Cycles**: ?
///
	case RL_A

/// Rotate B right through carry.
///
/// **Mnemonic**: `RR B`
///
/// **Cycles**: ?
///
	case RR_B

/// Rotate C right through carry.
///
/// **Mnemonic**: `RR C`
///
/// **Cycles**: ?
///
	case RR_C

/// Rotate D right through carry.
///
/// **Mnemonic**: `RR D`
///
/// **Cycles**: ?
///
	case RR_D

/// Rotate E right through carry.
///
/// **Mnemonic**: `RR E`
///
/// **Cycles**: ?
///
	case RR_E

/// Rotate H right through carry.
///
/// **Mnemonic**: `RR H`
///
/// **Cycles**: ?
///
	case RR_H

/// Rotate L right through carry.
///
/// **Mnemonic**: `RR L`
///
/// **Cycles**: ?
///
	case RR_L

/// Rotate value at memory HL right through carry.
///
/// **Mnemonic**: `RR (HL)`
///
/// **Cycles**: ?
///
	case RR_$HL

/// Rotate A right through carry.
///
/// **Mnemonic**: `RR A`
///
/// **Cycles**: ?
///
	case RR_A

/// Shift B left arithmetic.
///
/// **Mnemonic**: `SLA B`
///
/// **Cycles**: ?
///
	case SLA_B

/// Shift C left arithmetic.
///
/// **Mnemonic**: `SLA C`
///
/// **Cycles**: ?
///
	case SLA_C

/// Shift D left arithmetic.
///
/// **Mnemonic**: `SLA D`
///
/// **Cycles**: ?
///
	case SLA_D

/// Shift E left arithmetic.
///
/// **Mnemonic**: `SLA E`
///
/// **Cycles**: ?
///
	case SLA_E

/// Shift H left arithmetic.
///
/// **Mnemonic**: `SLA H`
///
/// **Cycles**: ?
///
	case SLA_H

/// Shift L left arithmetic.
///
/// **Mnemonic**: `SLA L`
///
/// **Cycles**: ?
///
	case SLA_L

/// Shift value at memory HL left arithmetic.
///
/// **Mnemonic**: `SLA (HL)`
///
/// **Cycles**: ?
///
	case SLA_$HL

/// Shift A left arithmetic.
///
/// **Mnemonic**: `SLA A`
///
/// **Cycles**: ?
///
	case SLA_A

/// Shift B right arithmetic.
///
/// **Mnemonic**: `SRA B`
///
/// **Cycles**: ?
///
	case SRA_B

/// Shift C right arithmetic.
///
/// **Mnemonic**: `SRA C`
///
/// **Cycles**: ?
///
	case SRA_C

/// Shift D right arithmetic.
///
/// **Mnemonic**: `SRA D`
///
/// **Cycles**: ?
///
	case SRA_D

/// Shift E right arithmetic.
///
/// **Mnemonic**: `SRA E`
///
/// **Cycles**: ?
///
	case SRA_E

/// Shift H right arithmetic.
///
/// **Mnemonic**: `SRA H`
///
/// **Cycles**: ?
///
	case SRA_H

/// Shift L right arithmetic.
///
/// **Mnemonic**: `SRA L`
///
/// **Cycles**: ?
///
	case SRA_L

/// Shift value at memory HL right arithmetic.
///
/// **Mnemonic**: `SRA (HL)`
///
/// **Cycles**: ?
///
	case SRA_$HL

/// Shift A right arithmetic.
///
/// **Mnemonic**: `SRA A`
///
/// **Cycles**: ?
///
	case SRA_A

/// Shift B left logical.
///
/// **Mnemonic**: `SWAP B`
///
/// **Cycles**: ?
///
	case SWAP_B

/// Shift C left logical.
///
/// **Mnemonic**: `SWAP C`
///
/// **Cycles**: ?
///
	case SWAP_C

/// Shift D left logical.
///
/// **Mnemonic**: `SWAP D`
///
/// **Cycles**: ?
///
	case SWAP_D

/// Shift E left logical.
///
/// **Mnemonic**: `SWAP E`
///
/// **Cycles**: ?
///
	case SWAP_E

/// Shift H left logical.
///
/// **Mnemonic**: `SWAP H`
///
/// **Cycles**: ?
///
	case SWAP_H

/// Shift L left logical.
///
/// **Mnemonic**: `SWAP L`
///
/// **Cycles**: ?
///
	case SWAP_L

/// Shift value at memory HL left logical.
///
/// **Mnemonic**: `SWAP (HL)`
///
/// **Cycles**: ?
///
	case SWAP_$HL

/// Shift A left logical.
///
/// **Mnemonic**: `SWAP A`
///
/// **Cycles**: ?
///
	case SWAP_A

/// Shift B right logical.
///
/// **Mnemonic**: `SRL B`
///
/// **Cycles**: ?
///
	case SRL_B

/// Shift C right logical.
///
/// **Mnemonic**: `SRL C`
///
/// **Cycles**: ?
///
	case SRL_C

/// Shift D right logical.
///
/// **Mnemonic**: `SRL D`
///
/// **Cycles**: ?
///
	case SRL_D

/// Shift E right logical.
///
/// **Mnemonic**: `SRL E`
///
/// **Cycles**: ?
///
	case SRL_E

/// Shift H right logical.
///
/// **Mnemonic**: `SRL H`
///
/// **Cycles**: ?
///
	case SRL_H

/// Shift L right logical.
///
/// **Mnemonic**: `SRL L`
///
/// **Cycles**: ?
///
	case SRL_L

/// Shift value at memory HL right logical.
///
/// **Mnemonic**: `SRL (HL)`
///
/// **Cycles**: ?
///
	case SRL_$HL

/// Shift A right logical.
///
/// **Mnemonic**: `SRL A`
///
/// **Cycles**: ?
///
	case SRL_A

/// Test bit 0 of B.
///
/// **Mnemonic**: `BIT 0, B`
///
/// **Cycles**: ?
///
	case BIT_0_B

/// Test bit 0 of C.
///
/// **Mnemonic**: `BIT 0, C`
///
/// **Cycles**: ?
///
	case BIT_0_C

/// Test bit 0 of D.
///
/// **Mnemonic**: `BIT 0, D`
///
/// **Cycles**: ?
///
	case BIT_0_D

/// Test bit 0 of E.
///
/// **Mnemonic**: `BIT 0, E`
///
/// **Cycles**: ?
///
	case BIT_0_E

/// Test bit 0 of H.
///
/// **Mnemonic**: `BIT 0, H`
///
/// **Cycles**: ?
///
	case BIT_0_H

/// Test bit 0 of L.
///
/// **Mnemonic**: `BIT 0, L`
///
/// **Cycles**: ?
///
	case BIT_0_L

/// Test bit 0 of value at memory HL.
///
/// **Mnemonic**: `BIT 0, (HL)`
///
/// **Cycles**: ?
///
	case BIT_0_$HL

/// Test bit 0 of A.
///
/// **Mnemonic**: `BIT 0, A`
///
/// **Cycles**: ?
///
	case BIT_0_A

/// Test bit 1 of B.
///
/// **Mnemonic**: `BIT 1, B`
///
/// **Cycles**: ?
///
	case BIT_1_B

/// Test bit 1 of C.
///
/// **Mnemonic**: `BIT 1, C`
///
/// **Cycles**: ?
///
	case BIT_1_C

/// Test bit 1 of D.
///
/// **Mnemonic**: `BIT 1, D`
///
/// **Cycles**: ?
///
	case BIT_1_D

/// Test bit 1 of E.
///
/// **Mnemonic**: `BIT 1, E`
///
/// **Cycles**: ?
///
	case BIT_1_E

/// Test bit 1 of H.
///
/// **Mnemonic**: `BIT 1, H`
///
/// **Cycles**: ?
///
	case BIT_1_H

/// Test bit 1 of L.
///
/// **Mnemonic**: `BIT 1, L`
///
/// **Cycles**: ?
///
	case BIT_1_L

/// Test bit 1 of value at memory HL.
///
/// **Mnemonic**: `BIT 1, (HL)`
///
/// **Cycles**: ?
///
	case BIT_1_$HL

/// Test bit 1 of A.
///
/// **Mnemonic**: `BIT 1, A`
///
/// **Cycles**: ?
///
	case BIT_1_A

/// Test bit 2 of B.
///
/// **Mnemonic**: `BIT 2, B`
///
/// **Cycles**: ?
///
	case BIT_2_B

/// Test bit 2 of C.
///
/// **Mnemonic**: `BIT 2, C`
///
/// **Cycles**: ?
///
	case BIT_2_C

/// Test bit 2 of D.
///
/// **Mnemonic**: `BIT 2, D`
///
/// **Cycles**: ?
///
	case BIT_2_D

/// Test bit 2 of E.
///
/// **Mnemonic**: `BIT 2, E`
///
/// **Cycles**: ?
///
	case BIT_2_E

/// Test bit 2 of H.
///
/// **Mnemonic**: `BIT 2, H`
///
/// **Cycles**: ?
///
	case BIT_2_H

/// Test bit 2 of L.
///
/// **Mnemonic**: `BIT 2, L`
///
/// **Cycles**: ?
///
	case BIT_2_L

/// Test bit 2 of value at memory HL.
///
/// **Mnemonic**: `BIT 2, (HL)`
///
/// **Cycles**: ?
///
	case BIT_2_$HL

/// Test bit 2 of A.
///
/// **Mnemonic**: `BIT 2, A`
///
/// **Cycles**: ?
///
	case BIT_2_A

/// Test bit 3 of B.
///
/// **Mnemonic**: `BIT 3, B`
///
/// **Cycles**: ?
///
	case BIT_3_B

/// Test bit 3 of C.
///
/// **Mnemonic**: `BIT 3, C`
///
/// **Cycles**: ?
///
	case BIT_3_C

/// Test bit 3 of D.
///
/// **Mnemonic**: `BIT 3, D`
///
/// **Cycles**: ?
///
	case BIT_3_D

/// Test bit 3 of E.
///
/// **Mnemonic**: `BIT 3, E`
///
/// **Cycles**: ?
///
	case BIT_3_E

/// Test bit 3 of H.
///
/// **Mnemonic**: `BIT 3, H`
///
/// **Cycles**: ?
///
	case BIT_3_H

/// Test bit 3 of L.
///
/// **Mnemonic**: `BIT 3, L`
///
/// **Cycles**: ?
///
	case BIT_3_L

/// Test bit 3 of value at memory HL.
///
/// **Mnemonic**: `BIT 3, (HL)`
///
/// **Cycles**: ?
///
	case BIT_3_$HL

/// Test bit 3 of A.
///
/// **Mnemonic**: `BIT 3, A`
///
/// **Cycles**: ?
///
	case BIT_3_A

/// Test bit 4 of B.
///
/// **Mnemonic**: `BIT 4, B`
///
/// **Cycles**: ?
///
	case BIT_4_B

/// Test bit 4 of C.
///
/// **Mnemonic**: `BIT 4, C`
///
/// **Cycles**: ?
///
	case BIT_4_C

/// Test bit 4 of D.
///
/// **Mnemonic**: `BIT 4, D`
///
/// **Cycles**: ?
///
	case BIT_4_D

/// Test bit 4 of E.
///
/// **Mnemonic**: `BIT 4, E`
///
/// **Cycles**: ?
///
	case BIT_4_E

/// Test bit 4 of H.
///
/// **Mnemonic**: `BIT 4, H`
///
/// **Cycles**: ?
///
	case BIT_4_H

/// Test bit 4 of L.
///
/// **Mnemonic**: `BIT 4, L`
///
/// **Cycles**: ?
///
	case BIT_4_L

/// Test bit 4 of value at memory HL.
///
/// **Mnemonic**: `BIT 4, (HL)`
///
/// **Cycles**: ?
///
	case BIT_4_$HL

/// Test bit 4 of A.
///
/// **Mnemonic**: `BIT 4, A`
///
/// **Cycles**: ?
///
	case BIT_4_A

/// Test bit 5 of B.
///
/// **Mnemonic**: `BIT 5, B`
///
/// **Cycles**: ?
///
	case BIT_5_B

/// Test bit 5 of C.
///
/// **Mnemonic**: `BIT 5, C`
///
/// **Cycles**: ?
///
	case BIT_5_C

/// Test bit 5 of D.
///
/// **Mnemonic**: `BIT 5, D`
///
/// **Cycles**: ?
///
	case BIT_5_D

/// Test bit 5 of E.
///
/// **Mnemonic**: `BIT 5, E`
///
/// **Cycles**: ?
///
	case BIT_5_E

/// Test bit 5 of H.
///
/// **Mnemonic**: `BIT 5, H`
///
/// **Cycles**: ?
///
	case BIT_5_H

/// Test bit 5 of L.
///
/// **Mnemonic**: `BIT 5, L`
///
/// **Cycles**: ?
///
	case BIT_5_L

/// Test bit 5 of value at memory HL.
///
/// **Mnemonic**: `BIT 5, (HL)`
///
/// **Cycles**: ?
///
	case BIT_5_$HL

/// Test bit 5 of A.
///
/// **Mnemonic**: `BIT 5, A`
///
/// **Cycles**: ?
///
	case BIT_5_A

/// Test bit 6 of B.
///
/// **Mnemonic**: `BIT 6, B`
///
/// **Cycles**: ?
///
	case BIT_6_B

/// Test bit 6 of C.
///
/// **Mnemonic**: `BIT 6, C`
///
/// **Cycles**: ?
///
	case BIT_6_C

/// Test bit 6 of D.
///
/// **Mnemonic**: `BIT 6, D`
///
/// **Cycles**: ?
///
	case BIT_6_D

/// Test bit 6 of E.
///
/// **Mnemonic**: `BIT 6, E`
///
/// **Cycles**: ?
///
	case BIT_6_E

/// Test bit 6 of H.
///
/// **Mnemonic**: `BIT 6, H`
///
/// **Cycles**: ?
///
	case BIT_6_H

/// Test bit 6 of L.
///
/// **Mnemonic**: `BIT 6, L`
///
/// **Cycles**: ?
///
	case BIT_6_L

/// Test bit 6 of value at memory HL.
///
/// **Mnemonic**: `BIT 6, (HL)`
///
/// **Cycles**: ?
///
	case BIT_6_$HL

/// Test bit 6 of A.
///
/// **Mnemonic**: `BIT 6, A`
///
/// **Cycles**: ?
///
	case BIT_6_A

/// Test bit 7 of B.
///
/// **Mnemonic**: `BIT 7, B`
///
/// **Cycles**: ?
///
	case BIT_7_B

/// Test bit 7 of C.
///
/// **Mnemonic**: `BIT 7, C`
///
/// **Cycles**: ?
///
	case BIT_7_C

/// Test bit 7 of D.
///
/// **Mnemonic**: `BIT 7, D`
///
/// **Cycles**: ?
///
	case BIT_7_D

/// Test bit 7 of E.
///
/// **Mnemonic**: `BIT 7, E`
///
/// **Cycles**: ?
///
	case BIT_7_E

/// Test bit 7 of H.
///
/// **Mnemonic**: `BIT 7, H`
///
/// **Cycles**: ?
///
	case BIT_7_H

/// Test bit 7 of L.
///
/// **Mnemonic**: `BIT 7, L`
///
/// **Cycles**: ?
///
	case BIT_7_L

/// Test bit 7 of value at memory HL.
///
/// **Mnemonic**: `BIT 7, (HL)`
///
/// **Cycles**: ?
///
	case BIT_7_$HL

/// Test bit 7 of A.
///
/// **Mnemonic**: `BIT 7, A`
///
/// **Cycles**: ?
///
	case BIT_7_A

/// Reset bit 0 of B.
///
/// **Mnemonic**: `RES 0, B`
///
/// **Cycles**: ?
///
	case RES_0_B

/// Reset bit 0 of C.
///
/// **Mnemonic**: `RES 0, C`
///
/// **Cycles**: ?
///
	case RES_0_C

/// Reset bit 0 of D.
///
/// **Mnemonic**: `RES 0, D`
///
/// **Cycles**: ?
///
	case RES_0_D

/// Reset bit 0 of E.
///
/// **Mnemonic**: `RES 0, E`
///
/// **Cycles**: ?
///
	case RES_0_E

/// Reset bit 0 of H.
///
/// **Mnemonic**: `RES 0, H`
///
/// **Cycles**: ?
///
	case RES_0_H

/// Reset bit 0 of L.
///
/// **Mnemonic**: `RES 0, L`
///
/// **Cycles**: ?
///
	case RES_0_L

/// Reset bit 0 of value at memory HL.
///
/// **Mnemonic**: `RES 0, (HL)`
///
/// **Cycles**: ?
///
	case RES_0_$HL

/// Reset bit 0 of A.
///
/// **Mnemonic**: `RES 0, A`
///
/// **Cycles**: ?
///
	case RES_0_A

/// Reset bit 1 of B.
///
/// **Mnemonic**: `RES 1, B`
///
/// **Cycles**: ?
///
	case RES_1_B

/// Reset bit 1 of C.
///
/// **Mnemonic**: `RES 1, C`
///
/// **Cycles**: ?
///
	case RES_1_C

/// Reset bit 1 of D.
///
/// **Mnemonic**: `RES 1, D`
///
/// **Cycles**: ?
///
	case RES_1_D

/// Reset bit 1 of E.
///
/// **Mnemonic**: `RES 1, E`
///
/// **Cycles**: ?
///
	case RES_1_E

/// Reset bit 1 of H.
///
/// **Mnemonic**: `RES 1, H`
///
/// **Cycles**: ?
///
	case RES_1_H

/// Reset bit 1 of L.
///
/// **Mnemonic**: `RES 1, L`
///
/// **Cycles**: ?
///
	case RES_1_L

/// Reset bit 1 of value at memory HL.
///
/// **Mnemonic**: `RES 1, (HL)`
///
/// **Cycles**: ?
///
	case RES_1_$HL

/// Reset bit 1 of A.
///
/// **Mnemonic**: `RES 1, A`
///
/// **Cycles**: ?
///
	case RES_1_A

/// Reset bit 2 of B.
///
/// **Mnemonic**: `RES 2, B`
///
/// **Cycles**: ?
///
	case RES_2_B

/// Reset bit 2 of C.
///
/// **Mnemonic**: `RES 2, C`
///
/// **Cycles**: ?
///
	case RES_2_C

/// Reset bit 2 of D.
///
/// **Mnemonic**: `RES 2, D`
///
/// **Cycles**: ?
///
	case RES_2_D

/// Reset bit 2 of E.
///
/// **Mnemonic**: `RES 2, E`
///
/// **Cycles**: ?
///
	case RES_2_E

/// Reset bit 2 of H.
///
/// **Mnemonic**: `RES 2, H`
///
/// **Cycles**: ?
///
	case RES_2_H

/// Reset bit 2 of L.
///
/// **Mnemonic**: `RES 2, L`
///
/// **Cycles**: ?
///
	case RES_2_L

/// Reset bit 2 of value at memory HL.
///
/// **Mnemonic**: `RES 2, (HL)`
///
/// **Cycles**: ?
///
	case RES_2_$HL

/// Reset bit 2 of A.
///
/// **Mnemonic**: `RES 2, A`
///
/// **Cycles**: ?
///
	case RES_2_A

/// Reset bit 3 of B.
///
/// **Mnemonic**: `RES 3, B`
///
/// **Cycles**: ?
///
	case RES_3_B

/// Reset bit 3 of C.
///
/// **Mnemonic**: `RES 3, C`
///
/// **Cycles**: ?
///
	case RES_3_C

/// Reset bit 3 of D.
///
/// **Mnemonic**: `RES 3, D`
///
/// **Cycles**: ?
///
	case RES_3_D

/// Reset bit 3 of E.
///
/// **Mnemonic**: `RES 3, E`
///
/// **Cycles**: ?
///
	case RES_3_E

/// Reset bit 3 of H.
///
/// **Mnemonic**: `RES 3, H`
///
/// **Cycles**: ?
///
	case RES_3_H

/// Reset bit 3 of L.
///
/// **Mnemonic**: `RES 3, L`
///
/// **Cycles**: ?
///
	case RES_3_L

/// Reset bit 3 of value at memory HL.
///
/// **Mnemonic**: `RES 3, (HL)`
///
/// **Cycles**: ?
///
	case RES_3_$HL

/// Reset bit 3 of A.
///
/// **Mnemonic**: `RES 3, A`
///
/// **Cycles**: ?
///
	case RES_3_A

/// Reset bit 4 of B.
///
/// **Mnemonic**: `RES 4, B`
///
/// **Cycles**: ?
///
	case RES_4_B

/// Reset bit 4 of C.
///
/// **Mnemonic**: `RES 4, C`
///
/// **Cycles**: ?
///
	case RES_4_C

/// Reset bit 4 of D.
///
/// **Mnemonic**: `RES 4, D`
///
/// **Cycles**: ?
///
	case RES_4_D

/// Reset bit 4 of E.
///
/// **Mnemonic**: `RES 4, E`
///
/// **Cycles**: ?
///
	case RES_4_E

/// Reset bit 4 of H.
///
/// **Mnemonic**: `RES 4, H`
///
/// **Cycles**: ?
///
	case RES_4_H

/// Reset bit 4 of L.
///
/// **Mnemonic**: `RES 4, L`
///
/// **Cycles**: ?
///
	case RES_4_L

/// Reset bit 4 of value at memory HL.
///
/// **Mnemonic**: `RES 4, (HL)`
///
/// **Cycles**: ?
///
	case RES_4_$HL

/// Reset bit 4 of A.
///
/// **Mnemonic**: `RES 4, A`
///
/// **Cycles**: ?
///
	case RES_4_A

/// Reset bit 5 of B.
///
/// **Mnemonic**: `RES 5, B`
///
/// **Cycles**: ?
///
	case RES_5_B

/// Reset bit 5 of C.
///
/// **Mnemonic**: `RES 5, C`
///
/// **Cycles**: ?
///
	case RES_5_C

/// Reset bit 5 of D.
///
/// **Mnemonic**: `RES 5, D`
///
/// **Cycles**: ?
///
	case RES_5_D

/// Reset bit 5 of E.
///
/// **Mnemonic**: `RES 5, E`
///
/// **Cycles**: ?
///
	case RES_5_E

/// Reset bit 5 of H.
///
/// **Mnemonic**: `RES 5, H`
///
/// **Cycles**: ?
///
	case RES_5_H

/// Reset bit 5 of L.
///
/// **Mnemonic**: `RES 5, L`
///
/// **Cycles**: ?
///
	case RES_5_L

/// Reset bit 5 of value at memory HL.
///
/// **Mnemonic**: `RES 5, (HL)`
///
/// **Cycles**: ?
///
	case RES_5_$HL

/// Reset bit 5 of A.
///
/// **Mnemonic**: `RES 5, A`
///
/// **Cycles**: ?
///
	case RES_5_A

/// Reset bit 6 of B.
///
/// **Mnemonic**: `RES 6, B`
///
/// **Cycles**: ?
///
	case RES_6_B

/// Reset bit 6 of C.
///
/// **Mnemonic**: `RES 6, C`
///
/// **Cycles**: ?
///
	case RES_6_C

/// Reset bit 6 of D.
///
/// **Mnemonic**: `RES 6, D`
///
/// **Cycles**: ?
///
	case RES_6_D

/// Reset bit 6 of E.
///
/// **Mnemonic**: `RES 6, E`
///
/// **Cycles**: ?
///
	case RES_6_E

/// Reset bit 6 of H.
///
/// **Mnemonic**: `RES 6, H`
///
/// **Cycles**: ?
///
	case RES_6_H

/// Reset bit 6 of L.
///
/// **Mnemonic**: `RES 6, L`
///
/// **Cycles**: ?
///
	case RES_6_L

/// Reset bit 6 of value at memory HL.
///
/// **Mnemonic**: `RES 6, (HL)`
///
/// **Cycles**: ?
///
	case RES_6_$HL

/// Reset bit 6 of A.
///
/// **Mnemonic**: `RES 6, A`
///
/// **Cycles**: ?
///
	case RES_6_A

/// Reset bit 7 of B.
///
/// **Mnemonic**: `RES 7, B`
///
/// **Cycles**: ?
///
	case RES_7_B

/// Reset bit 7 of C.
///
/// **Mnemonic**: `RES 7, C`
///
/// **Cycles**: ?
///
	case RES_7_C

/// Reset bit 7 of D.
///
/// **Mnemonic**: `RES 7, D`
///
/// **Cycles**: ?
///
	case RES_7_D

/// Reset bit 7 of E.
///
/// **Mnemonic**: `RES 7, E`
///
/// **Cycles**: ?
///
	case RES_7_E

/// Reset bit 7 of H.
///
/// **Mnemonic**: `RES 7, H`
///
/// **Cycles**: ?
///
	case RES_7_H

/// Reset bit 7 of L.
///
/// **Mnemonic**: `RES 7, L`
///
/// **Cycles**: ?
///
	case RES_7_L

/// Reset bit 7 of value at memory HL.
///
/// **Mnemonic**: `RES 7, (HL)`
///
/// **Cycles**: ?
///
	case RES_7_$HL

/// Reset bit 7 of A.
///
/// **Mnemonic**: `RES 7, A`
///
/// **Cycles**: ?
///
	case RES_7_A

/// Set bit 0 of B.
///
/// **Mnemonic**: `SET 0, B`
///
/// **Cycles**: ?
///
	case SET_0_B

/// Set bit 0 of C.
///
/// **Mnemonic**: `SET 0, C`
///
/// **Cycles**: ?
///
	case SET_0_C

/// Set bit 0 of D.
///
/// **Mnemonic**: `SET 0, D`
///
/// **Cycles**: ?
///
	case SET_0_D

/// Set bit 0 of E.
///
/// **Mnemonic**: `SET 0, E`
///
/// **Cycles**: ?
///
	case SET_0_E

/// Set bit 0 of H.
///
/// **Mnemonic**: `SET 0, H`
///
/// **Cycles**: ?
///
	case SET_0_H

/// Set bit 0 of L.
///
/// **Mnemonic**: `SET 0, L`
///
/// **Cycles**: ?
///
	case SET_0_L

/// Set bit 0 of value at memory HL.
///
/// **Mnemonic**: `SET 0, (HL)`
///
/// **Cycles**: ?
///
	case SET_0_$HL

/// Set bit 0 of A.
///
/// **Mnemonic**: `SET 0, A`
///
/// **Cycles**: ?
///
	case SET_0_A

/// Set bit 1 of B.
///
/// **Mnemonic**: `SET 1, B`
///
/// **Cycles**: ?
///
	case SET_1_B

/// Set bit 1 of C.
///
/// **Mnemonic**: `SET 1, C`
///
/// **Cycles**: ?
///
	case SET_1_C

/// Set bit 1 of D.
///
/// **Mnemonic**: `SET 1, D`
///
/// **Cycles**: ?
///
	case SET_1_D

/// Set bit 1 of E.
///
/// **Mnemonic**: `SET 1, E`
///
/// **Cycles**: ?
///
	case SET_1_E

/// Set bit 1 of H.
///
/// **Mnemonic**: `SET 1, H`
///
/// **Cycles**: ?
///
	case SET_1_H

/// Set bit 1 of L.
///
/// **Mnemonic**: `SET 1, L`
///
/// **Cycles**: ?
///
	case SET_1_L

/// Set bit 1 of value at memory HL.
///
/// **Mnemonic**: `SET 1, (HL)`
///
/// **Cycles**: ?
///
	case SET_1_$HL

/// Set bit 1 of A.
///
/// **Mnemonic**: `SET 1, A`
///
/// **Cycles**: ?
///
	case SET_1_A

/// Set bit 2 of B.
///
/// **Mnemonic**: `SET 2, B`
///
/// **Cycles**: ?
///
	case SET_2_B

/// Set bit 2 of C.
///
/// **Mnemonic**: `SET 2, C`
///
/// **Cycles**: ?
///
	case SET_2_C

/// Set bit 2 of D.
///
/// **Mnemonic**: `SET 2, D`
///
/// **Cycles**: ?
///
	case SET_2_D

/// Set bit 2 of E.
///
/// **Mnemonic**: `SET 2, E`
///
/// **Cycles**: ?
///
	case SET_2_E

/// Set bit 2 of H.
///
/// **Mnemonic**: `SET 2, H`
///
/// **Cycles**: ?
///
	case SET_2_H

/// Set bit 2 of L.
///
/// **Mnemonic**: `SET 2, L`
///
/// **Cycles**: ?
///
	case SET_2_L

/// Set bit 2 of value at memory HL.
///
/// **Mnemonic**: `SET 2, (HL)`
///
/// **Cycles**: ?
///
	case SET_2_$HL

/// Set bit 2 of A.
///
/// **Mnemonic**: `SET 2, A`
///
/// **Cycles**: ?
///
	case SET_2_A

/// Set bit 3 of B.
///
/// **Mnemonic**: `SET 3, B`
///
/// **Cycles**: ?
///
	case SET_3_B

/// Set bit 3 of C.
///
/// **Mnemonic**: `SET 3, C`
///
/// **Cycles**: ?
///
	case SET_3_C

/// Set bit 3 of D.
///
/// **Mnemonic**: `SET 3, D`
///
/// **Cycles**: ?
///
	case SET_3_D

/// Set bit 3 of E.
///
/// **Mnemonic**: `SET 3, E`
///
/// **Cycles**: ?
///
	case SET_3_E

/// Set bit 3 of H.
///
/// **Mnemonic**: `SET 3, H`
///
/// **Cycles**: ?
///
	case SET_3_H

/// Set bit 3 of L.
///
/// **Mnemonic**: `SET 3, L`
///
/// **Cycles**: ?
///
	case SET_3_L

/// Set bit 3 of value at memory HL.
///
/// **Mnemonic**: `SET 3, (HL)`
///
/// **Cycles**: ?
///
	case SET_3_$HL

/// Set bit 3 of A.
///
/// **Mnemonic**: `SET 3, A`
///
/// **Cycles**: ?
///
	case SET_3_A

/// Set bit 4 of B.
///
/// **Mnemonic**: `SET 4, B`
///
/// **Cycles**: ?
///
	case SET_4_B

/// Set bit 4 of C.
///
/// **Mnemonic**: `SET 4, C`
///
/// **Cycles**: ?
///
	case SET_4_C

/// Set bit 4 of D.
///
/// **Mnemonic**: `SET 4, D`
///
/// **Cycles**: ?
///
	case SET_4_D

/// Set bit 4 of E.
///
/// **Mnemonic**: `SET 4, E`
///
/// **Cycles**: ?
///
	case SET_4_E

/// Set bit 4 of H.
///
/// **Mnemonic**: `SET 4, H`
///
/// **Cycles**: ?
///
	case SET_4_H

/// Set bit 4 of L.
///
/// **Mnemonic**: `SET 4, L`
///
/// **Cycles**: ?
///
	case SET_4_L

/// Set bit 4 of value at memory HL.
///
/// **Mnemonic**: `SET 4, (HL)`
///
/// **Cycles**: ?
///
	case SET_4_$HL

/// Set bit 4 of A.
///
/// **Mnemonic**: `SET 4, A`
///
/// **Cycles**: ?
///
	case SET_4_A

/// Set bit 5 of B.
///
/// **Mnemonic**: `SET 5, B`
///
/// **Cycles**: ?
///
	case SET_5_B

/// Set bit 5 of C.
///
/// **Mnemonic**: `SET 5, C`
///
/// **Cycles**: ?
///
	case SET_5_C

/// Set bit 5 of D.
///
/// **Mnemonic**: `SET 5, D`
///
/// **Cycles**: ?
///
	case SET_5_D

/// Set bit 5 of E.
///
/// **Mnemonic**: `SET 5, E`
///
/// **Cycles**: ?
///
	case SET_5_E

/// Set bit 5 of H.
///
/// **Mnemonic**: `SET 5, H`
///
/// **Cycles**: ?
///
	case SET_5_H

/// Set bit 5 of L.
///
/// **Mnemonic**: `SET 5, L`
///
/// **Cycles**: ?
///
	case SET_5_L

/// Set bit 5 of value at memory HL.
///
/// **Mnemonic**: `SET 5, (HL)`
///
/// **Cycles**: ?
///
	case SET_5_$HL

/// Set bit 5 of A.
///
/// **Mnemonic**: `SET 5, A`
///
/// **Cycles**: ?
///
	case SET_5_A

/// Set bit 6 of B.
///
/// **Mnemonic**: `SET 6, B`
///
/// **Cycles**: ?
///
	case SET_6_B

/// Set bit 6 of C.
///
/// **Mnemonic**: `SET 6, C`
///
/// **Cycles**: ?
///
	case SET_6_C

/// Set bit 6 of D.
///
/// **Mnemonic**: `SET 6, D`
///
/// **Cycles**: ?
///
	case SET_6_D

/// Set bit 6 of E.
///
/// **Mnemonic**: `SET 6, E`
///
/// **Cycles**: ?
///
	case SET_6_E

/// Set bit 6 of H.
///
/// **Mnemonic**: `SET 6, H`
///
/// **Cycles**: ?
///
	case SET_6_H

/// Set bit 6 of L.
///
/// **Mnemonic**: `SET 6, L`
///
/// **Cycles**: ?
///
	case SET_6_L

/// Set bit 6 of value at memory HL.
///
/// **Mnemonic**: `SET 6, (HL)`
///
/// **Cycles**: ?
///
	case SET_6_$HL

/// Set bit 6 of A.
///
/// **Mnemonic**: `SET 6, A`
///
/// **Cycles**: ?
///
	case SET_6_A

/// Set bit 7 of B.
///
/// **Mnemonic**: `SET 7, B`
///
/// **Cycles**: ?
///
	case SET_7_B

/// Set bit 7 of C.
///
/// **Mnemonic**: `SET 7, C`
///
/// **Cycles**: ?
///
	case SET_7_C

/// Set bit 7 of D.
///
/// **Mnemonic**: `SET 7, D`
///
/// **Cycles**: ?
///
	case SET_7_D

/// Set bit 7 of E.
///
/// **Mnemonic**: `SET 7, E`
///
/// **Cycles**: ?
///
	case SET_7_E

/// Set bit 7 of H.
///
/// **Mnemonic**: `SET 7, H`
///
/// **Cycles**: ?
///
	case SET_7_H

/// Set bit 7 of L.
///
/// **Mnemonic**: `SET 7, L`
///
/// **Cycles**: ?
///
	case SET_7_L

/// Set bit 7 of value at memory HL.
///
/// **Mnemonic**: `SET 7, (HL)`
///
/// **Cycles**: ?
///
	case SET_7_$HL

/// Set bit 7 of A.
///
/// **Mnemonic**: `SET 7, A`
///
/// **Cycles**: ?
///
	case SET_7_A
	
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

extension BitInstruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x00:
				self = .RLC_B
			case 0x01:
				self = .RLC_C
			case 0x02:
				self = .RLC_D
			case 0x03:
				self = .RLC_E
			case 0x04:
				self = .RLC_H
			case 0x05:
				self = .RLC_L
			case 0x06:
				self = .RLC_$HL
			case 0x07:
				self = .RLC_A
			case 0x08:
				self = .RRC_B
			case 0x09:
				self = .RRC_C
			case 0x0A:
				self = .RRC_D
			case 0x0B:
				self = .RRC_E
			case 0x0C:
				self = .RRC_H
			case 0x0D:
				self = .RRC_L
			case 0x0E:
				self = .RRC_$HL
			case 0x0F:
				self = .RRC_A
			case 0x10:
				self = .RL_B
			case 0x11:
				self = .RL_C
			case 0x12:
				self = .RL_D
			case 0x13:
				self = .RL_E
			case 0x14:
				self = .RL_H
			case 0x15:
				self = .RL_L
			case 0x16:
				self = .RL_$HL
			case 0x17:
				self = .RL_A
			case 0x18:
				self = .RR_B
			case 0x19:
				self = .RR_C
			case 0x1A:
				self = .RR_D
			case 0x1B:
				self = .RR_E
			case 0x1C:
				self = .RR_H
			case 0x1D:
				self = .RR_L
			case 0x1E:
				self = .RR_$HL
			case 0x1F:
				self = .RR_A
			case 0x20:
				self = .SLA_B
			case 0x21:
				self = .SLA_C
			case 0x22:
				self = .SLA_D
			case 0x23:
				self = .SLA_E
			case 0x24:
				self = .SLA_H
			case 0x25:
				self = .SLA_L
			case 0x26:
				self = .SLA_$HL
			case 0x27:
				self = .SLA_A
			case 0x28:
				self = .SRA_B
			case 0x29:
				self = .SRA_C
			case 0x2A:
				self = .SRA_D
			case 0x2B:
				self = .SRA_E
			case 0x2C:
				self = .SRA_H
			case 0x2D:
				self = .SRA_L
			case 0x2E:
				self = .SRA_$HL
			case 0x2F:
				self = .SRA_A
			case 0x30:
				self = .SWAP_B
			case 0x31:
				self = .SWAP_C
			case 0x32:
				self = .SWAP_D
			case 0x33:
				self = .SWAP_E
			case 0x34:
				self = .SWAP_H
			case 0x35:
				self = .SWAP_L
			case 0x36:
				self = .SWAP_$HL
			case 0x37:
				self = .SWAP_A
			case 0x38:
				self = .SRL_B
			case 0x39:
				self = .SRL_C
			case 0x3A:
				self = .SRL_D
			case 0x3B:
				self = .SRL_E
			case 0x3C:
				self = .SRL_H
			case 0x3D:
				self = .SRL_L
			case 0x3E:
				self = .SRL_$HL
			case 0x3F:
				self = .SRL_A
			case 0x40:
				self = .BIT_0_B
			case 0x41:
				self = .BIT_0_C
			case 0x42:
				self = .BIT_0_D
			case 0x43:
				self = .BIT_0_E
			case 0x44:
				self = .BIT_0_H
			case 0x45:
				self = .BIT_0_L
			case 0x46:
				self = .BIT_0_$HL
			case 0x47:
				self = .BIT_0_A
			case 0x48:
				self = .BIT_1_B
			case 0x49:
				self = .BIT_1_C
			case 0x4A:
				self = .BIT_1_D
			case 0x4B:
				self = .BIT_1_E
			case 0x4C:
				self = .BIT_1_H
			case 0x4D:
				self = .BIT_1_L
			case 0x4E:
				self = .BIT_1_$HL
			case 0x4F:
				self = .BIT_1_A
			case 0x50:
				self = .BIT_2_B
			case 0x51:
				self = .BIT_2_C
			case 0x52:
				self = .BIT_2_D
			case 0x53:
				self = .BIT_2_E
			case 0x54:
				self = .BIT_2_H
			case 0x55:
				self = .BIT_2_L
			case 0x56:
				self = .BIT_2_$HL
			case 0x57:
				self = .BIT_2_A
			case 0x58:
				self = .BIT_3_B
			case 0x59:
				self = .BIT_3_C
			case 0x5A:
				self = .BIT_3_D
			case 0x5B:
				self = .BIT_3_E
			case 0x5C:
				self = .BIT_3_H
			case 0x5D:
				self = .BIT_3_L
			case 0x5E:
				self = .BIT_3_$HL
			case 0x5F:
				self = .BIT_3_A
			case 0x60:
				self = .BIT_4_B
			case 0x61:
				self = .BIT_4_C
			case 0x62:
				self = .BIT_4_D
			case 0x63:
				self = .BIT_4_E
			case 0x64:
				self = .BIT_4_H
			case 0x65:
				self = .BIT_4_L
			case 0x66:
				self = .BIT_4_$HL
			case 0x67:
				self = .BIT_4_A
			case 0x68:
				self = .BIT_5_B
			case 0x69:
				self = .BIT_5_C
			case 0x6A:
				self = .BIT_5_D
			case 0x6B:
				self = .BIT_5_E
			case 0x6C:
				self = .BIT_5_H
			case 0x6D:
				self = .BIT_5_L
			case 0x6E:
				self = .BIT_5_$HL
			case 0x6F:
				self = .BIT_5_A
			case 0x70:
				self = .BIT_6_B
			case 0x71:
				self = .BIT_6_C
			case 0x72:
				self = .BIT_6_D
			case 0x73:
				self = .BIT_6_E
			case 0x74:
				self = .BIT_6_H
			case 0x75:
				self = .BIT_6_L
			case 0x76:
				self = .BIT_6_$HL
			case 0x77:
				self = .BIT_6_A
			case 0x78:
				self = .BIT_7_B
			case 0x79:
				self = .BIT_7_C
			case 0x7A:
				self = .BIT_7_D
			case 0x7B:
				self = .BIT_7_E
			case 0x7C:
				self = .BIT_7_H
			case 0x7D:
				self = .BIT_7_L
			case 0x7E:
				self = .BIT_7_$HL
			case 0x7F:
				self = .BIT_7_A
			case 0x80:
				self = .RES_0_B
			case 0x81:
				self = .RES_0_C
			case 0x82:
				self = .RES_0_D
			case 0x83:
				self = .RES_0_E
			case 0x84:
				self = .RES_0_H
			case 0x85:
				self = .RES_0_L
			case 0x86:
				self = .RES_0_$HL
			case 0x87:
				self = .RES_0_A
			case 0x88:
				self = .RES_1_B
			case 0x89:
				self = .RES_1_C
			case 0x8A:
				self = .RES_1_D
			case 0x8B:
				self = .RES_1_E
			case 0x8C:
				self = .RES_1_H
			case 0x8D:
				self = .RES_1_L
			case 0x8E:
				self = .RES_1_$HL
			case 0x8F:
				self = .RES_1_A
			case 0x90:
				self = .RES_2_B
			case 0x91:
				self = .RES_2_C
			case 0x92:
				self = .RES_2_D
			case 0x93:
				self = .RES_2_E
			case 0x94:
				self = .RES_2_H
			case 0x95:
				self = .RES_2_L
			case 0x96:
				self = .RES_2_$HL
			case 0x97:
				self = .RES_2_A
			case 0x98:
				self = .RES_3_B
			case 0x99:
				self = .RES_3_C
			case 0x9A:
				self = .RES_3_D
			case 0x9B:
				self = .RES_3_E
			case 0x9C:
				self = .RES_3_H
			case 0x9D:
				self = .RES_3_L
			case 0x9E:
				self = .RES_3_$HL
			case 0x9F:
				self = .RES_3_A
			case 0xA0:
				self = .RES_4_B
			case 0xA1:
				self = .RES_4_C
			case 0xA2:
				self = .RES_4_D
			case 0xA3:
				self = .RES_4_E
			case 0xA4:
				self = .RES_4_H
			case 0xA5:
				self = .RES_4_L
			case 0xA6:
				self = .RES_4_$HL
			case 0xA7:
				self = .RES_4_A
			case 0xA8:
				self = .RES_5_B
			case 0xA9:
				self = .RES_5_C
			case 0xAA:
				self = .RES_5_D
			case 0xAB:
				self = .RES_5_E
			case 0xAC:
				self = .RES_5_H
			case 0xAD:
				self = .RES_5_L
			case 0xAE:
				self = .RES_5_$HL
			case 0xAF:
				self = .RES_5_A
			case 0xB0:
				self = .RES_6_B
			case 0xB1:
				self = .RES_6_C
			case 0xB2:
				self = .RES_6_D
			case 0xB3:
				self = .RES_6_E
			case 0xB4:
				self = .RES_6_H
			case 0xB5:
				self = .RES_6_L
			case 0xB6:
				self = .RES_6_$HL
			case 0xB7:
				self = .RES_6_A
			case 0xB8:
				self = .RES_7_B
			case 0xB9:
				self = .RES_7_C
			case 0xBA:
				self = .RES_7_D
			case 0xBB:
				self = .RES_7_E
			case 0xBC:
				self = .RES_7_H
			case 0xBD:
				self = .RES_7_L
			case 0xBE:
				self = .RES_7_$HL
			case 0xBF:
				self = .RES_7_A
			case 0xC0:
				self = .SET_0_B
			case 0xC1:
				self = .SET_0_C
			case 0xC2:
				self = .SET_0_D
			case 0xC3:
				self = .SET_0_E
			case 0xC4:
				self = .SET_0_H
			case 0xC5:
				self = .SET_0_L
			case 0xC6:
				self = .SET_0_$HL
			case 0xC7:
				self = .SET_0_A
			case 0xC8:
				self = .SET_1_B
			case 0xC9:
				self = .SET_1_C
			case 0xCA:
				self = .SET_1_D
			case 0xCB:
				self = .SET_1_E
			case 0xCC:
				self = .SET_1_H
			case 0xCD:
				self = .SET_1_L
			case 0xCE:
				self = .SET_1_$HL
			case 0xCF:
				self = .SET_1_A
			case 0xD0:
				self = .SET_2_B
			case 0xD1:
				self = .SET_2_C
			case 0xD2:
				self = .SET_2_D
			case 0xD3:
				self = .SET_2_E
			case 0xD4:
				self = .SET_2_H
			case 0xD5:
				self = .SET_2_L
			case 0xD6:
				self = .SET_2_$HL
			case 0xD7:
				self = .SET_2_A
			case 0xD8:
				self = .SET_3_B
			case 0xD9:
				self = .SET_3_C
			case 0xDA:
				self = .SET_3_D
			case 0xDB:
				self = .SET_3_E
			case 0xDC:
				self = .SET_3_H
			case 0xDD:
				self = .SET_3_L
			case 0xDE:
				self = .SET_3_$HL
			case 0xDF:
				self = .SET_3_A
			case 0xE0:
				self = .SET_4_B
			case 0xE1:
				self = .SET_4_C
			case 0xE2:
				self = .SET_4_D
			case 0xE3:
				self = .SET_4_E
			case 0xE4:
				self = .SET_4_H
			case 0xE5:
				self = .SET_4_L
			case 0xE6:
				self = .SET_4_$HL
			case 0xE7:
				self = .SET_4_A
			case 0xE8:
				self = .SET_5_B
			case 0xE9:
				self = .SET_5_C
			case 0xEA:
				self = .SET_5_D
			case 0xEB:
				self = .SET_5_E
			case 0xEC:
				self = .SET_5_H
			case 0xED:
				self = .SET_5_L
			case 0xEE:
				self = .SET_5_$HL
			case 0xEF:
				self = .SET_5_A
			case 0xF0:
				self = .SET_6_B
			case 0xF1:
				self = .SET_6_C
			case 0xF2:
				self = .SET_6_D
			case 0xF3:
				self = .SET_6_E
			case 0xF4:
				self = .SET_6_H
			case 0xF5:
				self = .SET_6_L
			case 0xF6:
				self = .SET_6_$HL
			case 0xF7:
				self = .SET_6_A
			case 0xF8:
				self = .SET_7_B
			case 0xF9:
				self = .SET_7_C
			case 0xFA:
				self = .SET_7_D
			case 0xFB:
				self = .SET_7_E
			case 0xFC:
				self = .SET_7_H
			case 0xFD:
				self = .SET_7_L
			case 0xFE:
				self = .SET_7_$HL
			case 0xFF:
				self = .SET_7_A
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .RLC_B:
				return [0x00]
			case .RLC_C:
				return [0x01]
			case .RLC_D:
				return [0x02]
			case .RLC_E:
				return [0x03]
			case .RLC_H:
				return [0x04]
			case .RLC_L:
				return [0x05]
			case .RLC_$HL:
				return [0x06]
			case .RLC_A:
				return [0x07]
			case .RRC_B:
				return [0x08]
			case .RRC_C:
				return [0x09]
			case .RRC_D:
				return [0x0A]
			case .RRC_E:
				return [0x0B]
			case .RRC_H:
				return [0x0C]
			case .RRC_L:
				return [0x0D]
			case .RRC_$HL:
				return [0x0E]
			case .RRC_A:
				return [0x0F]
			case .RL_B:
				return [0x10]
			case .RL_C:
				return [0x11]
			case .RL_D:
				return [0x12]
			case .RL_E:
				return [0x13]
			case .RL_H:
				return [0x14]
			case .RL_L:
				return [0x15]
			case .RL_$HL:
				return [0x16]
			case .RL_A:
				return [0x17]
			case .RR_B:
				return [0x18]
			case .RR_C:
				return [0x19]
			case .RR_D:
				return [0x1A]
			case .RR_E:
				return [0x1B]
			case .RR_H:
				return [0x1C]
			case .RR_L:
				return [0x1D]
			case .RR_$HL:
				return [0x1E]
			case .RR_A:
				return [0x1F]
			case .SLA_B:
				return [0x20]
			case .SLA_C:
				return [0x21]
			case .SLA_D:
				return [0x22]
			case .SLA_E:
				return [0x23]
			case .SLA_H:
				return [0x24]
			case .SLA_L:
				return [0x25]
			case .SLA_$HL:
				return [0x26]
			case .SLA_A:
				return [0x27]
			case .SRA_B:
				return [0x28]
			case .SRA_C:
				return [0x29]
			case .SRA_D:
				return [0x2A]
			case .SRA_E:
				return [0x2B]
			case .SRA_H:
				return [0x2C]
			case .SRA_L:
				return [0x2D]
			case .SRA_$HL:
				return [0x2E]
			case .SRA_A:
				return [0x2F]
			case .SWAP_B:
				return [0x30]
			case .SWAP_C:
				return [0x31]
			case .SWAP_D:
				return [0x32]
			case .SWAP_E:
				return [0x33]
			case .SWAP_H:
				return [0x34]
			case .SWAP_L:
				return [0x35]
			case .SWAP_$HL:
				return [0x36]
			case .SWAP_A:
				return [0x37]
			case .SRL_B:
				return [0x38]
			case .SRL_C:
				return [0x39]
			case .SRL_D:
				return [0x3A]
			case .SRL_E:
				return [0x3B]
			case .SRL_H:
				return [0x3C]
			case .SRL_L:
				return [0x3D]
			case .SRL_$HL:
				return [0x3E]
			case .SRL_A:
				return [0x3F]
			case .BIT_0_B:
				return [0x40]
			case .BIT_0_C:
				return [0x41]
			case .BIT_0_D:
				return [0x42]
			case .BIT_0_E:
				return [0x43]
			case .BIT_0_H:
				return [0x44]
			case .BIT_0_L:
				return [0x45]
			case .BIT_0_$HL:
				return [0x46]
			case .BIT_0_A:
				return [0x47]
			case .BIT_1_B:
				return [0x48]
			case .BIT_1_C:
				return [0x49]
			case .BIT_1_D:
				return [0x4A]
			case .BIT_1_E:
				return [0x4B]
			case .BIT_1_H:
				return [0x4C]
			case .BIT_1_L:
				return [0x4D]
			case .BIT_1_$HL:
				return [0x4E]
			case .BIT_1_A:
				return [0x4F]
			case .BIT_2_B:
				return [0x50]
			case .BIT_2_C:
				return [0x51]
			case .BIT_2_D:
				return [0x52]
			case .BIT_2_E:
				return [0x53]
			case .BIT_2_H:
				return [0x54]
			case .BIT_2_L:
				return [0x55]
			case .BIT_2_$HL:
				return [0x56]
			case .BIT_2_A:
				return [0x57]
			case .BIT_3_B:
				return [0x58]
			case .BIT_3_C:
				return [0x59]
			case .BIT_3_D:
				return [0x5A]
			case .BIT_3_E:
				return [0x5B]
			case .BIT_3_H:
				return [0x5C]
			case .BIT_3_L:
				return [0x5D]
			case .BIT_3_$HL:
				return [0x5E]
			case .BIT_3_A:
				return [0x5F]
			case .BIT_4_B:
				return [0x60]
			case .BIT_4_C:
				return [0x61]
			case .BIT_4_D:
				return [0x62]
			case .BIT_4_E:
				return [0x63]
			case .BIT_4_H:
				return [0x64]
			case .BIT_4_L:
				return [0x65]
			case .BIT_4_$HL:
				return [0x66]
			case .BIT_4_A:
				return [0x67]
			case .BIT_5_B:
				return [0x68]
			case .BIT_5_C:
				return [0x69]
			case .BIT_5_D:
				return [0x6A]
			case .BIT_5_E:
				return [0x6B]
			case .BIT_5_H:
				return [0x6C]
			case .BIT_5_L:
				return [0x6D]
			case .BIT_5_$HL:
				return [0x6E]
			case .BIT_5_A:
				return [0x6F]
			case .BIT_6_B:
				return [0x70]
			case .BIT_6_C:
				return [0x71]
			case .BIT_6_D:
				return [0x72]
			case .BIT_6_E:
				return [0x73]
			case .BIT_6_H:
				return [0x74]
			case .BIT_6_L:
				return [0x75]
			case .BIT_6_$HL:
				return [0x76]
			case .BIT_6_A:
				return [0x77]
			case .BIT_7_B:
				return [0x78]
			case .BIT_7_C:
				return [0x79]
			case .BIT_7_D:
				return [0x7A]
			case .BIT_7_E:
				return [0x7B]
			case .BIT_7_H:
				return [0x7C]
			case .BIT_7_L:
				return [0x7D]
			case .BIT_7_$HL:
				return [0x7E]
			case .BIT_7_A:
				return [0x7F]
			case .RES_0_B:
				return [0x80]
			case .RES_0_C:
				return [0x81]
			case .RES_0_D:
				return [0x82]
			case .RES_0_E:
				return [0x83]
			case .RES_0_H:
				return [0x84]
			case .RES_0_L:
				return [0x85]
			case .RES_0_$HL:
				return [0x86]
			case .RES_0_A:
				return [0x87]
			case .RES_1_B:
				return [0x88]
			case .RES_1_C:
				return [0x89]
			case .RES_1_D:
				return [0x8A]
			case .RES_1_E:
				return [0x8B]
			case .RES_1_H:
				return [0x8C]
			case .RES_1_L:
				return [0x8D]
			case .RES_1_$HL:
				return [0x8E]
			case .RES_1_A:
				return [0x8F]
			case .RES_2_B:
				return [0x90]
			case .RES_2_C:
				return [0x91]
			case .RES_2_D:
				return [0x92]
			case .RES_2_E:
				return [0x93]
			case .RES_2_H:
				return [0x94]
			case .RES_2_L:
				return [0x95]
			case .RES_2_$HL:
				return [0x96]
			case .RES_2_A:
				return [0x97]
			case .RES_3_B:
				return [0x98]
			case .RES_3_C:
				return [0x99]
			case .RES_3_D:
				return [0x9A]
			case .RES_3_E:
				return [0x9B]
			case .RES_3_H:
				return [0x9C]
			case .RES_3_L:
				return [0x9D]
			case .RES_3_$HL:
				return [0x9E]
			case .RES_3_A:
				return [0x9F]
			case .RES_4_B:
				return [0xA0]
			case .RES_4_C:
				return [0xA1]
			case .RES_4_D:
				return [0xA2]
			case .RES_4_E:
				return [0xA3]
			case .RES_4_H:
				return [0xA4]
			case .RES_4_L:
				return [0xA5]
			case .RES_4_$HL:
				return [0xA6]
			case .RES_4_A:
				return [0xA7]
			case .RES_5_B:
				return [0xA8]
			case .RES_5_C:
				return [0xA9]
			case .RES_5_D:
				return [0xAA]
			case .RES_5_E:
				return [0xAB]
			case .RES_5_H:
				return [0xAC]
			case .RES_5_L:
				return [0xAD]
			case .RES_5_$HL:
				return [0xAE]
			case .RES_5_A:
				return [0xAF]
			case .RES_6_B:
				return [0xB0]
			case .RES_6_C:
				return [0xB1]
			case .RES_6_D:
				return [0xB2]
			case .RES_6_E:
				return [0xB3]
			case .RES_6_H:
				return [0xB4]
			case .RES_6_L:
				return [0xB5]
			case .RES_6_$HL:
				return [0xB6]
			case .RES_6_A:
				return [0xB7]
			case .RES_7_B:
				return [0xB8]
			case .RES_7_C:
				return [0xB9]
			case .RES_7_D:
				return [0xBA]
			case .RES_7_E:
				return [0xBB]
			case .RES_7_H:
				return [0xBC]
			case .RES_7_L:
				return [0xBD]
			case .RES_7_$HL:
				return [0xBE]
			case .RES_7_A:
				return [0xBF]
			case .SET_0_B:
				return [0xC0]
			case .SET_0_C:
				return [0xC1]
			case .SET_0_D:
				return [0xC2]
			case .SET_0_E:
				return [0xC3]
			case .SET_0_H:
				return [0xC4]
			case .SET_0_L:
				return [0xC5]
			case .SET_0_$HL:
				return [0xC6]
			case .SET_0_A:
				return [0xC7]
			case .SET_1_B:
				return [0xC8]
			case .SET_1_C:
				return [0xC9]
			case .SET_1_D:
				return [0xCA]
			case .SET_1_E:
				return [0xCB]
			case .SET_1_H:
				return [0xCC]
			case .SET_1_L:
				return [0xCD]
			case .SET_1_$HL:
				return [0xCE]
			case .SET_1_A:
				return [0xCF]
			case .SET_2_B:
				return [0xD0]
			case .SET_2_C:
				return [0xD1]
			case .SET_2_D:
				return [0xD2]
			case .SET_2_E:
				return [0xD3]
			case .SET_2_H:
				return [0xD4]
			case .SET_2_L:
				return [0xD5]
			case .SET_2_$HL:
				return [0xD6]
			case .SET_2_A:
				return [0xD7]
			case .SET_3_B:
				return [0xD8]
			case .SET_3_C:
				return [0xD9]
			case .SET_3_D:
				return [0xDA]
			case .SET_3_E:
				return [0xDB]
			case .SET_3_H:
				return [0xDC]
			case .SET_3_L:
				return [0xDD]
			case .SET_3_$HL:
				return [0xDE]
			case .SET_3_A:
				return [0xDF]
			case .SET_4_B:
				return [0xE0]
			case .SET_4_C:
				return [0xE1]
			case .SET_4_D:
				return [0xE2]
			case .SET_4_E:
				return [0xE3]
			case .SET_4_H:
				return [0xE4]
			case .SET_4_L:
				return [0xE5]
			case .SET_4_$HL:
				return [0xE6]
			case .SET_4_A:
				return [0xE7]
			case .SET_5_B:
				return [0xE8]
			case .SET_5_C:
				return [0xE9]
			case .SET_5_D:
				return [0xEA]
			case .SET_5_E:
				return [0xEB]
			case .SET_5_H:
				return [0xEC]
			case .SET_5_L:
				return [0xED]
			case .SET_5_$HL:
				return [0xEE]
			case .SET_5_A:
				return [0xEF]
			case .SET_6_B:
				return [0xF0]
			case .SET_6_C:
				return [0xF1]
			case .SET_6_D:
				return [0xF2]
			case .SET_6_E:
				return [0xF3]
			case .SET_6_H:
				return [0xF4]
			case .SET_6_L:
				return [0xF5]
			case .SET_6_$HL:
				return [0xF6]
			case .SET_6_A:
				return [0xF7]
			case .SET_7_B:
				return [0xF8]
			case .SET_7_C:
				return [0xF9]
			case .SET_7_D:
				return [0xFA]
			case .SET_7_E:
				return [0xFB]
			case .SET_7_H:
				return [0xFC]
			case .SET_7_L:
				return [0xFD]
			case .SET_7_$HL:
				return [0xFE]
			case .SET_7_A:
				return [0xFF]
			case .unknown(let byte):
				return [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension BitInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .RLC_B:
					return "RLC B"
				case .RLC_C:
					return "RLC C"
				case .RLC_D:
					return "RLC D"
				case .RLC_E:
					return "RLC E"
				case .RLC_H:
					return "RLC H"
				case .RLC_L:
					return "RLC L"
				case .RLC_$HL:
					return "RLC (HL)"
				case .RLC_A:
					return "RLC A"
				case .RRC_B:
					return "RRC B"
				case .RRC_C:
					return "RRC C"
				case .RRC_D:
					return "RRC D"
				case .RRC_E:
					return "RRC E"
				case .RRC_H:
					return "RRC H"
				case .RRC_L:
					return "RRC L"
				case .RRC_$HL:
					return "RRC (HL)"
				case .RRC_A:
					return "RRC A"
				case .RL_B:
					return "RL B"
				case .RL_C:
					return "RL C"
				case .RL_D:
					return "RL D"
				case .RL_E:
					return "RL E"
				case .RL_H:
					return "RL H"
				case .RL_L:
					return "RL L"
				case .RL_$HL:
					return "RL (HL)"
				case .RL_A:
					return "RL A"
				case .RR_B:
					return "RR B"
				case .RR_C:
					return "RR C"
				case .RR_D:
					return "RR D"
				case .RR_E:
					return "RR E"
				case .RR_H:
					return "RR H"
				case .RR_L:
					return "RR L"
				case .RR_$HL:
					return "RR (HL)"
				case .RR_A:
					return "RR A"
				case .SLA_B:
					return "SLA B"
				case .SLA_C:
					return "SLA C"
				case .SLA_D:
					return "SLA D"
				case .SLA_E:
					return "SLA E"
				case .SLA_H:
					return "SLA H"
				case .SLA_L:
					return "SLA L"
				case .SLA_$HL:
					return "SLA (HL)"
				case .SLA_A:
					return "SLA A"
				case .SRA_B:
					return "SRA B"
				case .SRA_C:
					return "SRA C"
				case .SRA_D:
					return "SRA D"
				case .SRA_E:
					return "SRA E"
				case .SRA_H:
					return "SRA H"
				case .SRA_L:
					return "SRA L"
				case .SRA_$HL:
					return "SRA (HL)"
				case .SRA_A:
					return "SRA A"
				case .SWAP_B:
					return "SWAP B"
				case .SWAP_C:
					return "SWAP C"
				case .SWAP_D:
					return "SWAP D"
				case .SWAP_E:
					return "SWAP E"
				case .SWAP_H:
					return "SWAP H"
				case .SWAP_L:
					return "SWAP L"
				case .SWAP_$HL:
					return "SWAP (HL)"
				case .SWAP_A:
					return "SWAP A"
				case .SRL_B:
					return "SRL B"
				case .SRL_C:
					return "SRL C"
				case .SRL_D:
					return "SRL D"
				case .SRL_E:
					return "SRL E"
				case .SRL_H:
					return "SRL H"
				case .SRL_L:
					return "SRL L"
				case .SRL_$HL:
					return "SRL (HL)"
				case .SRL_A:
					return "SRL A"
				case .BIT_0_B:
					return "BIT 0, B"
				case .BIT_0_C:
					return "BIT 0, C"
				case .BIT_0_D:
					return "BIT 0, D"
				case .BIT_0_E:
					return "BIT 0, E"
				case .BIT_0_H:
					return "BIT 0, H"
				case .BIT_0_L:
					return "BIT 0, L"
				case .BIT_0_$HL:
					return "BIT 0, (HL)"
				case .BIT_0_A:
					return "BIT 0, A"
				case .BIT_1_B:
					return "BIT 1, B"
				case .BIT_1_C:
					return "BIT 1, C"
				case .BIT_1_D:
					return "BIT 1, D"
				case .BIT_1_E:
					return "BIT 1, E"
				case .BIT_1_H:
					return "BIT 1, H"
				case .BIT_1_L:
					return "BIT 1, L"
				case .BIT_1_$HL:
					return "BIT 1, (HL)"
				case .BIT_1_A:
					return "BIT 1, A"
				case .BIT_2_B:
					return "BIT 2, B"
				case .BIT_2_C:
					return "BIT 2, C"
				case .BIT_2_D:
					return "BIT 2, D"
				case .BIT_2_E:
					return "BIT 2, E"
				case .BIT_2_H:
					return "BIT 2, H"
				case .BIT_2_L:
					return "BIT 2, L"
				case .BIT_2_$HL:
					return "BIT 2, (HL)"
				case .BIT_2_A:
					return "BIT 2, A"
				case .BIT_3_B:
					return "BIT 3, B"
				case .BIT_3_C:
					return "BIT 3, C"
				case .BIT_3_D:
					return "BIT 3, D"
				case .BIT_3_E:
					return "BIT 3, E"
				case .BIT_3_H:
					return "BIT 3, H"
				case .BIT_3_L:
					return "BIT 3, L"
				case .BIT_3_$HL:
					return "BIT 3, (HL)"
				case .BIT_3_A:
					return "BIT 3, A"
				case .BIT_4_B:
					return "BIT 4, B"
				case .BIT_4_C:
					return "BIT 4, C"
				case .BIT_4_D:
					return "BIT 4, D"
				case .BIT_4_E:
					return "BIT 4, E"
				case .BIT_4_H:
					return "BIT 4, H"
				case .BIT_4_L:
					return "BIT 4, L"
				case .BIT_4_$HL:
					return "BIT 4, (HL)"
				case .BIT_4_A:
					return "BIT 4, A"
				case .BIT_5_B:
					return "BIT 5, B"
				case .BIT_5_C:
					return "BIT 5, C"
				case .BIT_5_D:
					return "BIT 5, D"
				case .BIT_5_E:
					return "BIT 5, E"
				case .BIT_5_H:
					return "BIT 5, H"
				case .BIT_5_L:
					return "BIT 5, L"
				case .BIT_5_$HL:
					return "BIT 5, (HL)"
				case .BIT_5_A:
					return "BIT 5, A"
				case .BIT_6_B:
					return "BIT 6, B"
				case .BIT_6_C:
					return "BIT 6, C"
				case .BIT_6_D:
					return "BIT 6, D"
				case .BIT_6_E:
					return "BIT 6, E"
				case .BIT_6_H:
					return "BIT 6, H"
				case .BIT_6_L:
					return "BIT 6, L"
				case .BIT_6_$HL:
					return "BIT 6, (HL)"
				case .BIT_6_A:
					return "BIT 6, A"
				case .BIT_7_B:
					return "BIT 7, B"
				case .BIT_7_C:
					return "BIT 7, C"
				case .BIT_7_D:
					return "BIT 7, D"
				case .BIT_7_E:
					return "BIT 7, E"
				case .BIT_7_H:
					return "BIT 7, H"
				case .BIT_7_L:
					return "BIT 7, L"
				case .BIT_7_$HL:
					return "BIT 7, (HL)"
				case .BIT_7_A:
					return "BIT 7, A"
				case .RES_0_B:
					return "RES 0, B"
				case .RES_0_C:
					return "RES 0, C"
				case .RES_0_D:
					return "RES 0, D"
				case .RES_0_E:
					return "RES 0, E"
				case .RES_0_H:
					return "RES 0, H"
				case .RES_0_L:
					return "RES 0, L"
				case .RES_0_$HL:
					return "RES 0, (HL)"
				case .RES_0_A:
					return "RES 0, A"
				case .RES_1_B:
					return "RES 1, B"
				case .RES_1_C:
					return "RES 1, C"
				case .RES_1_D:
					return "RES 1, D"
				case .RES_1_E:
					return "RES 1, E"
				case .RES_1_H:
					return "RES 1, H"
				case .RES_1_L:
					return "RES 1, L"
				case .RES_1_$HL:
					return "RES 1, (HL)"
				case .RES_1_A:
					return "RES 1, A"
				case .RES_2_B:
					return "RES 2, B"
				case .RES_2_C:
					return "RES 2, C"
				case .RES_2_D:
					return "RES 2, D"
				case .RES_2_E:
					return "RES 2, E"
				case .RES_2_H:
					return "RES 2, H"
				case .RES_2_L:
					return "RES 2, L"
				case .RES_2_$HL:
					return "RES 2, (HL)"
				case .RES_2_A:
					return "RES 2, A"
				case .RES_3_B:
					return "RES 3, B"
				case .RES_3_C:
					return "RES 3, C"
				case .RES_3_D:
					return "RES 3, D"
				case .RES_3_E:
					return "RES 3, E"
				case .RES_3_H:
					return "RES 3, H"
				case .RES_3_L:
					return "RES 3, L"
				case .RES_3_$HL:
					return "RES 3, (HL)"
				case .RES_3_A:
					return "RES 3, A"
				case .RES_4_B:
					return "RES 4, B"
				case .RES_4_C:
					return "RES 4, C"
				case .RES_4_D:
					return "RES 4, D"
				case .RES_4_E:
					return "RES 4, E"
				case .RES_4_H:
					return "RES 4, H"
				case .RES_4_L:
					return "RES 4, L"
				case .RES_4_$HL:
					return "RES 4, (HL)"
				case .RES_4_A:
					return "RES 4, A"
				case .RES_5_B:
					return "RES 5, B"
				case .RES_5_C:
					return "RES 5, C"
				case .RES_5_D:
					return "RES 5, D"
				case .RES_5_E:
					return "RES 5, E"
				case .RES_5_H:
					return "RES 5, H"
				case .RES_5_L:
					return "RES 5, L"
				case .RES_5_$HL:
					return "RES 5, (HL)"
				case .RES_5_A:
					return "RES 5, A"
				case .RES_6_B:
					return "RES 6, B"
				case .RES_6_C:
					return "RES 6, C"
				case .RES_6_D:
					return "RES 6, D"
				case .RES_6_E:
					return "RES 6, E"
				case .RES_6_H:
					return "RES 6, H"
				case .RES_6_L:
					return "RES 6, L"
				case .RES_6_$HL:
					return "RES 6, (HL)"
				case .RES_6_A:
					return "RES 6, A"
				case .RES_7_B:
					return "RES 7, B"
				case .RES_7_C:
					return "RES 7, C"
				case .RES_7_D:
					return "RES 7, D"
				case .RES_7_E:
					return "RES 7, E"
				case .RES_7_H:
					return "RES 7, H"
				case .RES_7_L:
					return "RES 7, L"
				case .RES_7_$HL:
					return "RES 7, (HL)"
				case .RES_7_A:
					return "RES 7, A"
				case .SET_0_B:
					return "SET 0, B"
				case .SET_0_C:
					return "SET 0, C"
				case .SET_0_D:
					return "SET 0, D"
				case .SET_0_E:
					return "SET 0, E"
				case .SET_0_H:
					return "SET 0, H"
				case .SET_0_L:
					return "SET 0, L"
				case .SET_0_$HL:
					return "SET 0, (HL)"
				case .SET_0_A:
					return "SET 0, A"
				case .SET_1_B:
					return "SET 1, B"
				case .SET_1_C:
					return "SET 1, C"
				case .SET_1_D:
					return "SET 1, D"
				case .SET_1_E:
					return "SET 1, E"
				case .SET_1_H:
					return "SET 1, H"
				case .SET_1_L:
					return "SET 1, L"
				case .SET_1_$HL:
					return "SET 1, (HL)"
				case .SET_1_A:
					return "SET 1, A"
				case .SET_2_B:
					return "SET 2, B"
				case .SET_2_C:
					return "SET 2, C"
				case .SET_2_D:
					return "SET 2, D"
				case .SET_2_E:
					return "SET 2, E"
				case .SET_2_H:
					return "SET 2, H"
				case .SET_2_L:
					return "SET 2, L"
				case .SET_2_$HL:
					return "SET 2, (HL)"
				case .SET_2_A:
					return "SET 2, A"
				case .SET_3_B:
					return "SET 3, B"
				case .SET_3_C:
					return "SET 3, C"
				case .SET_3_D:
					return "SET 3, D"
				case .SET_3_E:
					return "SET 3, E"
				case .SET_3_H:
					return "SET 3, H"
				case .SET_3_L:
					return "SET 3, L"
				case .SET_3_$HL:
					return "SET 3, (HL)"
				case .SET_3_A:
					return "SET 3, A"
				case .SET_4_B:
					return "SET 4, B"
				case .SET_4_C:
					return "SET 4, C"
				case .SET_4_D:
					return "SET 4, D"
				case .SET_4_E:
					return "SET 4, E"
				case .SET_4_H:
					return "SET 4, H"
				case .SET_4_L:
					return "SET 4, L"
				case .SET_4_$HL:
					return "SET 4, (HL)"
				case .SET_4_A:
					return "SET 4, A"
				case .SET_5_B:
					return "SET 5, B"
				case .SET_5_C:
					return "SET 5, C"
				case .SET_5_D:
					return "SET 5, D"
				case .SET_5_E:
					return "SET 5, E"
				case .SET_5_H:
					return "SET 5, H"
				case .SET_5_L:
					return "SET 5, L"
				case .SET_5_$HL:
					return "SET 5, (HL)"
				case .SET_5_A:
					return "SET 5, A"
				case .SET_6_B:
					return "SET 6, B"
				case .SET_6_C:
					return "SET 6, C"
				case .SET_6_D:
					return "SET 6, D"
				case .SET_6_E:
					return "SET 6, E"
				case .SET_6_H:
					return "SET 6, H"
				case .SET_6_L:
					return "SET 6, L"
				case .SET_6_$HL:
					return "SET 6, (HL)"
				case .SET_6_A:
					return "SET 6, A"
				case .SET_7_B:
					return "SET 7, B"
				case .SET_7_C:
					return "SET 7, C"
				case .SET_7_D:
					return "SET 7, D"
				case .SET_7_E:
					return "SET 7, E"
				case .SET_7_H:
					return "SET 7, H"
				case .SET_7_L:
					return "SET 7, L"
				case .SET_7_$HL:
					return "SET 7, (HL)"
				case .SET_7_A:
					return "SET 7, A"
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
		}
	}
}

extension BitInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x00:
				self = .RLC_B
			case 0x01:
				self = .RLC_C
			case 0x02:
				self = .RLC_D
			case 0x03:
				self = .RLC_E
			case 0x04:
				self = .RLC_H
			case 0x05:
				self = .RLC_L
			case 0x06:
				self = .RLC_$HL
			case 0x07:
				self = .RLC_A
			case 0x08:
				self = .RRC_B
			case 0x09:
				self = .RRC_C
			case 0x0A:
				self = .RRC_D
			case 0x0B:
				self = .RRC_E
			case 0x0C:
				self = .RRC_H
			case 0x0D:
				self = .RRC_L
			case 0x0E:
				self = .RRC_$HL
			case 0x0F:
				self = .RRC_A
			case 0x10:
				self = .RL_B
			case 0x11:
				self = .RL_C
			case 0x12:
				self = .RL_D
			case 0x13:
				self = .RL_E
			case 0x14:
				self = .RL_H
			case 0x15:
				self = .RL_L
			case 0x16:
				self = .RL_$HL
			case 0x17:
				self = .RL_A
			case 0x18:
				self = .RR_B
			case 0x19:
				self = .RR_C
			case 0x1A:
				self = .RR_D
			case 0x1B:
				self = .RR_E
			case 0x1C:
				self = .RR_H
			case 0x1D:
				self = .RR_L
			case 0x1E:
				self = .RR_$HL
			case 0x1F:
				self = .RR_A
			case 0x20:
				self = .SLA_B
			case 0x21:
				self = .SLA_C
			case 0x22:
				self = .SLA_D
			case 0x23:
				self = .SLA_E
			case 0x24:
				self = .SLA_H
			case 0x25:
				self = .SLA_L
			case 0x26:
				self = .SLA_$HL
			case 0x27:
				self = .SLA_A
			case 0x28:
				self = .SRA_B
			case 0x29:
				self = .SRA_C
			case 0x2A:
				self = .SRA_D
			case 0x2B:
				self = .SRA_E
			case 0x2C:
				self = .SRA_H
			case 0x2D:
				self = .SRA_L
			case 0x2E:
				self = .SRA_$HL
			case 0x2F:
				self = .SRA_A
			case 0x30:
				self = .SWAP_B
			case 0x31:
				self = .SWAP_C
			case 0x32:
				self = .SWAP_D
			case 0x33:
				self = .SWAP_E
			case 0x34:
				self = .SWAP_H
			case 0x35:
				self = .SWAP_L
			case 0x36:
				self = .SWAP_$HL
			case 0x37:
				self = .SWAP_A
			case 0x38:
				self = .SRL_B
			case 0x39:
				self = .SRL_C
			case 0x3A:
				self = .SRL_D
			case 0x3B:
				self = .SRL_E
			case 0x3C:
				self = .SRL_H
			case 0x3D:
				self = .SRL_L
			case 0x3E:
				self = .SRL_$HL
			case 0x3F:
				self = .SRL_A
			case 0x40:
				self = .BIT_0_B
			case 0x41:
				self = .BIT_0_C
			case 0x42:
				self = .BIT_0_D
			case 0x43:
				self = .BIT_0_E
			case 0x44:
				self = .BIT_0_H
			case 0x45:
				self = .BIT_0_L
			case 0x46:
				self = .BIT_0_$HL
			case 0x47:
				self = .BIT_0_A
			case 0x48:
				self = .BIT_1_B
			case 0x49:
				self = .BIT_1_C
			case 0x4A:
				self = .BIT_1_D
			case 0x4B:
				self = .BIT_1_E
			case 0x4C:
				self = .BIT_1_H
			case 0x4D:
				self = .BIT_1_L
			case 0x4E:
				self = .BIT_1_$HL
			case 0x4F:
				self = .BIT_1_A
			case 0x50:
				self = .BIT_2_B
			case 0x51:
				self = .BIT_2_C
			case 0x52:
				self = .BIT_2_D
			case 0x53:
				self = .BIT_2_E
			case 0x54:
				self = .BIT_2_H
			case 0x55:
				self = .BIT_2_L
			case 0x56:
				self = .BIT_2_$HL
			case 0x57:
				self = .BIT_2_A
			case 0x58:
				self = .BIT_3_B
			case 0x59:
				self = .BIT_3_C
			case 0x5A:
				self = .BIT_3_D
			case 0x5B:
				self = .BIT_3_E
			case 0x5C:
				self = .BIT_3_H
			case 0x5D:
				self = .BIT_3_L
			case 0x5E:
				self = .BIT_3_$HL
			case 0x5F:
				self = .BIT_3_A
			case 0x60:
				self = .BIT_4_B
			case 0x61:
				self = .BIT_4_C
			case 0x62:
				self = .BIT_4_D
			case 0x63:
				self = .BIT_4_E
			case 0x64:
				self = .BIT_4_H
			case 0x65:
				self = .BIT_4_L
			case 0x66:
				self = .BIT_4_$HL
			case 0x67:
				self = .BIT_4_A
			case 0x68:
				self = .BIT_5_B
			case 0x69:
				self = .BIT_5_C
			case 0x6A:
				self = .BIT_5_D
			case 0x6B:
				self = .BIT_5_E
			case 0x6C:
				self = .BIT_5_H
			case 0x6D:
				self = .BIT_5_L
			case 0x6E:
				self = .BIT_5_$HL
			case 0x6F:
				self = .BIT_5_A
			case 0x70:
				self = .BIT_6_B
			case 0x71:
				self = .BIT_6_C
			case 0x72:
				self = .BIT_6_D
			case 0x73:
				self = .BIT_6_E
			case 0x74:
				self = .BIT_6_H
			case 0x75:
				self = .BIT_6_L
			case 0x76:
				self = .BIT_6_$HL
			case 0x77:
				self = .BIT_6_A
			case 0x78:
				self = .BIT_7_B
			case 0x79:
				self = .BIT_7_C
			case 0x7A:
				self = .BIT_7_D
			case 0x7B:
				self = .BIT_7_E
			case 0x7C:
				self = .BIT_7_H
			case 0x7D:
				self = .BIT_7_L
			case 0x7E:
				self = .BIT_7_$HL
			case 0x7F:
				self = .BIT_7_A
			case 0x80:
				self = .RES_0_B
			case 0x81:
				self = .RES_0_C
			case 0x82:
				self = .RES_0_D
			case 0x83:
				self = .RES_0_E
			case 0x84:
				self = .RES_0_H
			case 0x85:
				self = .RES_0_L
			case 0x86:
				self = .RES_0_$HL
			case 0x87:
				self = .RES_0_A
			case 0x88:
				self = .RES_1_B
			case 0x89:
				self = .RES_1_C
			case 0x8A:
				self = .RES_1_D
			case 0x8B:
				self = .RES_1_E
			case 0x8C:
				self = .RES_1_H
			case 0x8D:
				self = .RES_1_L
			case 0x8E:
				self = .RES_1_$HL
			case 0x8F:
				self = .RES_1_A
			case 0x90:
				self = .RES_2_B
			case 0x91:
				self = .RES_2_C
			case 0x92:
				self = .RES_2_D
			case 0x93:
				self = .RES_2_E
			case 0x94:
				self = .RES_2_H
			case 0x95:
				self = .RES_2_L
			case 0x96:
				self = .RES_2_$HL
			case 0x97:
				self = .RES_2_A
			case 0x98:
				self = .RES_3_B
			case 0x99:
				self = .RES_3_C
			case 0x9A:
				self = .RES_3_D
			case 0x9B:
				self = .RES_3_E
			case 0x9C:
				self = .RES_3_H
			case 0x9D:
				self = .RES_3_L
			case 0x9E:
				self = .RES_3_$HL
			case 0x9F:
				self = .RES_3_A
			case 0xA0:
				self = .RES_4_B
			case 0xA1:
				self = .RES_4_C
			case 0xA2:
				self = .RES_4_D
			case 0xA3:
				self = .RES_4_E
			case 0xA4:
				self = .RES_4_H
			case 0xA5:
				self = .RES_4_L
			case 0xA6:
				self = .RES_4_$HL
			case 0xA7:
				self = .RES_4_A
			case 0xA8:
				self = .RES_5_B
			case 0xA9:
				self = .RES_5_C
			case 0xAA:
				self = .RES_5_D
			case 0xAB:
				self = .RES_5_E
			case 0xAC:
				self = .RES_5_H
			case 0xAD:
				self = .RES_5_L
			case 0xAE:
				self = .RES_5_$HL
			case 0xAF:
				self = .RES_5_A
			case 0xB0:
				self = .RES_6_B
			case 0xB1:
				self = .RES_6_C
			case 0xB2:
				self = .RES_6_D
			case 0xB3:
				self = .RES_6_E
			case 0xB4:
				self = .RES_6_H
			case 0xB5:
				self = .RES_6_L
			case 0xB6:
				self = .RES_6_$HL
			case 0xB7:
				self = .RES_6_A
			case 0xB8:
				self = .RES_7_B
			case 0xB9:
				self = .RES_7_C
			case 0xBA:
				self = .RES_7_D
			case 0xBB:
				self = .RES_7_E
			case 0xBC:
				self = .RES_7_H
			case 0xBD:
				self = .RES_7_L
			case 0xBE:
				self = .RES_7_$HL
			case 0xBF:
				self = .RES_7_A
			case 0xC0:
				self = .SET_0_B
			case 0xC1:
				self = .SET_0_C
			case 0xC2:
				self = .SET_0_D
			case 0xC3:
				self = .SET_0_E
			case 0xC4:
				self = .SET_0_H
			case 0xC5:
				self = .SET_0_L
			case 0xC6:
				self = .SET_0_$HL
			case 0xC7:
				self = .SET_0_A
			case 0xC8:
				self = .SET_1_B
			case 0xC9:
				self = .SET_1_C
			case 0xCA:
				self = .SET_1_D
			case 0xCB:
				self = .SET_1_E
			case 0xCC:
				self = .SET_1_H
			case 0xCD:
				self = .SET_1_L
			case 0xCE:
				self = .SET_1_$HL
			case 0xCF:
				self = .SET_1_A
			case 0xD0:
				self = .SET_2_B
			case 0xD1:
				self = .SET_2_C
			case 0xD2:
				self = .SET_2_D
			case 0xD3:
				self = .SET_2_E
			case 0xD4:
				self = .SET_2_H
			case 0xD5:
				self = .SET_2_L
			case 0xD6:
				self = .SET_2_$HL
			case 0xD7:
				self = .SET_2_A
			case 0xD8:
				self = .SET_3_B
			case 0xD9:
				self = .SET_3_C
			case 0xDA:
				self = .SET_3_D
			case 0xDB:
				self = .SET_3_E
			case 0xDC:
				self = .SET_3_H
			case 0xDD:
				self = .SET_3_L
			case 0xDE:
				self = .SET_3_$HL
			case 0xDF:
				self = .SET_3_A
			case 0xE0:
				self = .SET_4_B
			case 0xE1:
				self = .SET_4_C
			case 0xE2:
				self = .SET_4_D
			case 0xE3:
				self = .SET_4_E
			case 0xE4:
				self = .SET_4_H
			case 0xE5:
				self = .SET_4_L
			case 0xE6:
				self = .SET_4_$HL
			case 0xE7:
				self = .SET_4_A
			case 0xE8:
				self = .SET_5_B
			case 0xE9:
				self = .SET_5_C
			case 0xEA:
				self = .SET_5_D
			case 0xEB:
				self = .SET_5_E
			case 0xEC:
				self = .SET_5_H
			case 0xED:
				self = .SET_5_L
			case 0xEE:
				self = .SET_5_$HL
			case 0xEF:
				self = .SET_5_A
			case 0xF0:
				self = .SET_6_B
			case 0xF1:
				self = .SET_6_C
			case 0xF2:
				self = .SET_6_D
			case 0xF3:
				self = .SET_6_E
			case 0xF4:
				self = .SET_6_H
			case 0xF5:
				self = .SET_6_L
			case 0xF6:
				self = .SET_6_$HL
			case 0xF7:
				self = .SET_6_A
			case 0xF8:
				self = .SET_7_B
			case 0xF9:
				self = .SET_7_C
			case 0xFA:
				self = .SET_7_D
			case 0xFB:
				self = .SET_7_E
			case 0xFC:
				self = .SET_7_H
			case 0xFD:
				self = .SET_7_L
			case 0xFE:
				self = .SET_7_$HL
			case 0xFF:
				self = .SET_7_A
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

extension BitInstruction: Sendable {

}
