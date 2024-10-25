//
//  IXOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension IXOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .ADD_IX_BC:
				fatalError("Not Implemented")
			case .ADD_IX_DE:
				fatalError("Not Implemented")
			case .LD_IX_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$nn_IX(let address):
				fatalError("Not Implemented")
			case .INC_IX:
				fatalError("Not Implemented")
			case .INC_IXH:
				fatalError("Not Implemented")
			case .DEC_IXH:
				fatalError("Not Implemented")
			case .LD_IXH_n(let immediate):
				fatalError("Not Implemented")
			case .ADD_IX_IX:
				fatalError("Not Implemented")
			case .LD_IX_$nn(let address):
				fatalError("Not Implemented")
			case .DEC_IX:
				fatalError("Not Implemented")
			case .INC_IXL:
				fatalError("Not Implemented")
			case .DEC_IXL:
				fatalError("Not Implemented")
			case .LD_IXL_n(let immediate):
				fatalError("Not Implemented")
			case .INC_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .DEC_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_n(let displacement, let immediate):
				fatalError("Not Implemented")
			case .ADD_IX_SP:
				fatalError("Not Implemented")
			case .LD_B_IXH:
				fatalError("Not Implemented")
			case .LD_B_IXL:
				fatalError("Not Implemented")
			case .LD_B_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_C_IXH:
				fatalError("Not Implemented")
			case .LD_C_IXL:
				fatalError("Not Implemented")
			case .LD_C_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_D_IXH:
				fatalError("Not Implemented")
			case .LD_D_IXL:
				fatalError("Not Implemented")
			case .LD_D_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_E_IXH:
				fatalError("Not Implemented")
			case .LD_E_IXL:
				fatalError("Not Implemented")
			case .LD_E_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IXH_B:
				fatalError("Not Implemented")
			case .LD_IXH_C:
				fatalError("Not Implemented")
			case .LD_IXH_D:
				fatalError("Not Implemented")
			case .LD_IXH_E:
				fatalError("Not Implemented")
			case .LD_IXH_IXH:
				fatalError("Not Implemented")
			case .LD_IXH_IXL:
				fatalError("Not Implemented")
			case .LD_H_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IXH_A:
				fatalError("Not Implemented")
			case .LD_IXL_B:
				fatalError("Not Implemented")
			case .LD_IXL_C:
				fatalError("Not Implemented")
			case .LD_IXL_D:
				fatalError("Not Implemented")
			case .LD_IXL_E:
				fatalError("Not Implemented")
			case .LD_IXL_IXH:
				fatalError("Not Implemented")
			case .LD_IXL_IXL:
				fatalError("Not Implemented")
			case .LD_L_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .LD_IXL_A:
				fatalError("Not Implemented")
			case .LD_$IX_d_B(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_C(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_D(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_E(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_H(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_L(let displacement):
				fatalError("Not Implemented")
			case .LD_$IX_d_A(let displacement):
				fatalError("Not Implemented")
			case .LD_A_IXH:
				fatalError("Not Implemented")
			case .LD_A_IXL:
				fatalError("Not Implemented")
			case .LD_A_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .ADD_A_IXH:
				fatalError("Not Implemented")
			case .ADD_A_IXL:
				fatalError("Not Implemented")
			case .ADD_A_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .ADC_A_IXH:
				fatalError("Not Implemented")
			case .ADC_A_IXL:
				fatalError("Not Implemented")
			case .ADC_A_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SUB_IXH:
				fatalError("Not Implemented")
			case .SUB_IXL:
				fatalError("Not Implemented")
			case .SUB_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .SBC_A_IXH:
				fatalError("Not Implemented")
			case .SBC_A_IXL:
				fatalError("Not Implemented")
			case .SBC_A_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .AND_IXH:
				fatalError("Not Implemented")
			case .AND_IXL:
				fatalError("Not Implemented")
			case .AND_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .XOR_IXH:
				fatalError("Not Implemented")
			case .XOR_IXL:
				fatalError("Not Implemented")
			case .XOR_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .OR_IXH:
				fatalError("Not Implemented")
			case .OR_IXL:
				fatalError("Not Implemented")
			case .OR_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .CP_IXH:
				fatalError("Not Implemented")
			case .CP_IXL:
				fatalError("Not Implemented")
			case .CP_$IX_d(let displacement):
				fatalError("Not Implemented")
			case .CB(let opcodes):
				fatalError("Not Implemented")
			case .POP_IX:
				fatalError("Not Implemented")
			case .EX_$SP_IX:
				fatalError("Not Implemented")
			case .PUSH_IX:
				fatalError("Not Implemented")
			case .JP_$IX:
				fatalError("Not Implemented")
			case .LD_SP_IX:
				fatalError("Not Implemented")
			case .unknown:
				fatalError("Not Implemented")
		}
	}
}
