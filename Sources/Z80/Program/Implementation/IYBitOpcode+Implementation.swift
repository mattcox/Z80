//
//  IYBitOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension IYBitOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .RLC_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RLC_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RRC_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RL_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RR_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SLA_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SRA_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SLL_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SRL_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .BIT_0_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_1_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_2_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_3_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_4_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_5_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_6_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .BIT_7_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_0_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_1_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_2_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_3_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_4_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_5_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_6_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .RES_7_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_0_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_1_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_2_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_3_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_4_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_5_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_6_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SET_7_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .unknown:
				fatalError("Not Implemented")
		}
	}
}
