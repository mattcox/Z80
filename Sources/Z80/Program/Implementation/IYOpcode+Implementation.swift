//
//  IYOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension IYOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .ADD_IY_BC:
				fatalError("Not Implemented")
			case .ADD_IY_DE:
				fatalError("Not Implemented")
			case .LD_IY_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$nn_IY(let address):
				fatalError("Not Implemented")
			case .INC_IY:
				fatalError("Not Implemented")
			case .INC_IYH:
				fatalError("Not Implemented")
			case .DEC_IYH:
				fatalError("Not Implemented")
			case .LD_IYH_n(let immediate):
				fatalError("Not Implemented")
			case .ADD_IY_IY:
				fatalError("Not Implemented")
			case .LD_IY_$nn(let address):
				fatalError("Not Implemented")
			case .DEC_IY:
				fatalError("Not Implemented")
			case .INC_IYL:
				fatalError("Not Implemented")
			case .DEC_IYL:
				fatalError("Not Implemented")
			case .LD_IYL_n(let immediate):
				fatalError("Not Implemented")
			case .INC_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .DEC_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_n(let displacement, let immediate):
				fatalError("Not Implemented")
			case .ADD_IY_SP:
				fatalError("Not Implemented")
			case .LD_B_IYH:
				fatalError("Not Implemented")
			case .LD_B_IYL:
				fatalError("Not Implemented")
			case .LD_B_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_C_IYH:
				fatalError("Not Implemented")
			case .LD_C_IYL:
				fatalError("Not Implemented")
			case .LD_C_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_D_IYH:
				fatalError("Not Implemented")
			case .LD_D_IYL:
				fatalError("Not Implemented")
			case .LD_D_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_E_IYH:
				fatalError("Not Implemented")
			case .LD_E_IYL:
				fatalError("Not Implemented")
			case .LD_E_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IYH_B:
				fatalError("Not Implemented")
			case .LD_IYH_C:
				fatalError("Not Implemented")
			case .LD_IYH_D:
				fatalError("Not Implemented")
			case .LD_IYH_E:
				fatalError("Not Implemented")
			case .LD_IYH_IYH:
				fatalError("Not Implemented")
			case .LD_IYH_IYL:
				fatalError("Not Implemented")
			case .LD_H_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IYH_A:
				fatalError("Not Implemented")
			case .LD_IYL_B:
				fatalError("Not Implemented")
			case .LD_IYL_C:
				fatalError("Not Implemented")
			case .LD_IYL_D:
				fatalError("Not Implemented")
			case .LD_IYL_E:
				fatalError("Not Implemented")
			case .LD_IYL_IYH:
				fatalError("Not Implemented")
			case .LD_IYL_IYL:
				fatalError("Not Implemented")
			case .LD_L_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IYL_A:
				fatalError("Not Implemented")
			case .LD_$IY_d_B(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_C(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_D(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_E(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_H(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_L(let displacement):
				fatalError("Not Implemented")
			case .LD_$IY_d_A(let displacement):
				fatalError("Not Implemented")
			case .LD_A_IYH:
				fatalError("Not Implemented")
			case .LD_A_IYL:
				fatalError("Not Implemented")
			case .LD_A_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .ADD_A_IYH:
				fatalError("Not Implemented")
			case .ADD_A_IYL:
				fatalError("Not Implemented")
			case .ADD_A_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .ADC_A_IYH:
				fatalError("Not Implemented")
			case .ADC_A_IYL:
				fatalError("Not Implemented")
			case .ADC_A_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SUB_IYH:
				fatalError("Not Implemented")
			case .SUB_IYL:
				fatalError("Not Implemented")
			case .SUB_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .SBC_A_IYH:
				fatalError("Not Implemented")
			case .SBC_A_IYL:
				fatalError("Not Implemented")
			case .SBC_A_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .AND_IYH:
				fatalError("Not Implemented")
			case .AND_IYL:
				fatalError("Not Implemented")
			case .AND_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .XOR_IYH:
				fatalError("Not Implemented")
			case .XOR_IYL:
				fatalError("Not Implemented")
			case .XOR_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .OR_IYH:
				fatalError("Not Implemented")
			case .OR_IYL:
				fatalError("Not Implemented")
			case .OR_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .CP_IYH:
				fatalError("Not Implemented")
			case .CP_IYL:
				fatalError("Not Implemented")
			case .CP_$IY_d(let displacement):
				fatalError("Not Implemented")
			case .CB(let opcodes):
				fatalError("Not Implemented")
			case .POP_IY:
				fatalError("Not Implemented")
			case .EX_$SP_IY:
				fatalError("Not Implemented")
			case .PUSH_IY:
				fatalError("Not Implemented")
			case .JP_$IY:
				fatalError("Not Implemented")
			case .LD_SP_IY:
				fatalError("Not Implemented")
			case .unknown:
				fatalError("Not Implemented")
		}
	}
}
