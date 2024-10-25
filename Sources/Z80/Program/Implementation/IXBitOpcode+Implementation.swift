//
//  IXBitOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension IXBitOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .RLC_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RL_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RR_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .BIT_0_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_1_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_2_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_3_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_4_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_5_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_6_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_7_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .unknown:
				fatalError("Not Implemented")
		}
	}
}
