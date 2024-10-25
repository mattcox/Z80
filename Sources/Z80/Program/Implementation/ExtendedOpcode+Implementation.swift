//
//  ExtendedOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension ExtendedOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .IN_B_$C:
				fatalError("Not Implemented")
			case .OUT_$C_B:
				fatalError("Not Implemented")
			case .SBC_HL_BC:
				fatalError("Not Implemented")
			case .LD_$nn_BC(let address):
				fatalError("Not Implemented")
			case .NEG:
				fatalError("Not Implemented")
			case .RETN:
				fatalError("Not Implemented")
			case .IM_0:
				fatalError("Not Implemented")
			case .LD_I_A:
				fatalError("Not Implemented")
			case .IN_C_$C:
				fatalError("Not Implemented")
			case .OUT_$C_C:
				fatalError("Not Implemented")
			case .ADC_HL_BC:
				fatalError("Not Implemented")
			case .LD_BC_$nn(let address):
				fatalError("Not Implemented")
			case .RETI:
				fatalError("Not Implemented")
			case .LD_R_A:
				fatalError("Not Implemented")
			case .IN_D_$C:
				fatalError("Not Implemented")
			case .OUT_$C_D:
				fatalError("Not Implemented")
			case .SBC_HL_DE:
				fatalError("Not Implemented")
			case .LD_$nn_DE(let address):
				fatalError("Not Implemented")
			case .IM_1:
				fatalError("Not Implemented")
			case .LD_A_I:
				fatalError("Not Implemented")
			case .IN_E_$C:
				fatalError("Not Implemented")
			case .OUT_$C_E:
				fatalError("Not Implemented")
			case .ADC_HL_DE:
				fatalError("Not Implemented")
			case .LD_DE_$nn(let address):
				fatalError("Not Implemented")
			case .IM_2:
				fatalError("Not Implemented")
			case .LD_A_R:
				fatalError("Not Implemented")
			case .IN_H_$C:
				fatalError("Not Implemented")
			case .OUT_$C_H:
				fatalError("Not Implemented")
			case .SBC_HL_HL:
				fatalError("Not Implemented")
			case .LD_$nn_HL(let address):
				fatalError("Not Implemented")
			case .RRD:
				fatalError("Not Implemented")
			case .IN_L_$C:
				fatalError("Not Implemented")
			case .OUT_$C_L:
				fatalError("Not Implemented")
			case .ADC_HL_HL:
				fatalError("Not Implemented")
			case .LD_HL_$nn(let address):
				fatalError("Not Implemented")
			case .RLD:
				fatalError("Not Implemented")
			case .IN_$C:
				fatalError("Not Implemented")
			case .OUT_$C_0:
				fatalError("Not Implemented")
			case .SBC_HL_SP:
				fatalError("Not Implemented")
			case .LD_$nn_SP(let address):
				fatalError("Not Implemented")
			case .IN_A_$C:
				fatalError("Not Implemented")
			case .OUT_$C_A:
				fatalError("Not Implemented")
			case .ADC_HL_SP:
				fatalError("Not Implemented")
			case .LD_SP_$nn(let address):
				fatalError("Not Implemented")
			case .LDI:
				fatalError("Not Implemented")
			case .CPI:
				fatalError("Not Implemented")
			case .INI:
				fatalError("Not Implemented")
			case .OUTI:
				fatalError("Not Implemented")
			case .LDD:
				fatalError("Not Implemented")
			case .CPD:
				fatalError("Not Implemented")
			case .IND:
				fatalError("Not Implemented")
			case .OUTD:
				fatalError("Not Implemented")
			case .LDIR:
				fatalError("Not Implemented")
			case .CPIR:
				fatalError("Not Implemented")
			case .INIR:
				fatalError("Not Implemented")
			case .OTIR:
				fatalError("Not Implemented")
			case .LDDR:
				fatalError("Not Implemented")
			case .CPDR:
				fatalError("Not Implemented")
			case .INDR:
				fatalError("Not Implemented")
			case .OTDR:
				fatalError("Not Implemented")
			case .unknown:
				fatalError("Not Implemented")
		}
	}
}
