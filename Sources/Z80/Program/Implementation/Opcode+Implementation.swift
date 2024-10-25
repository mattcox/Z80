//
//  Opcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension Opcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) -> Int {
		switch self {
			case .NOP:
				fatalError("Not Implemented")
			case .LD_BC_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$BC_A:
				fatalError("Not Implemented")
			case .INC_BC:
				fatalError("Not Implemented")
			case .INC_B:
				fatalError("Not Implemented")
			case .DEC_B:
				fatalError("Not Implemented")
			case .LD_B_n(let immediate):
				fatalError("Not Implemented")
			case .RLCA:
				fatalError("Not Implemented")
			case .EX_AF_AF₁:
				fatalError("Not Implemented")
			case .ADD_HL_BC:
				fatalError("Not Implemented")
			case .LD_A_$BC:
				fatalError("Not Implemented")
			case .DEC_BC:
				fatalError("Not Implemented")
			case .INC_C:
				fatalError("Not Implemented")
			case .DEC_C:
				fatalError("Not Implemented")
			case .LD_C_n(let immediate):
				fatalError("Not Implemented")
			case .RRCA:
				fatalError("Not Implemented")
			case .DJNZ_d(let displacement):
				fatalError("Not Implemented")
			case .LD_DE_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$DE_A:
				fatalError("Not Implemented")
			case .INC_DE:
				fatalError("Not Implemented")
			case .INC_D:
				fatalError("Not Implemented")
			case .DEC_D:
				fatalError("Not Implemented")
			case .LD_D_n(let immediate):
				fatalError("Not Implemented")
			case .RLA:
				fatalError("Not Implemented")
			case .JR_d(let displacement):
				fatalError("Not Implemented")
			case .ADD_HL_DE:
				fatalError("Not Implemented")
			case .LD_A_$DE:
				fatalError("Not Implemented")
			case .DEC_DE:
				fatalError("Not Implemented")
			case .INC_E:
				fatalError("Not Implemented")
			case .DEC_E:
				fatalError("Not Implemented")
			case .LD_E_n(let immediate):
				fatalError("Not Implemented")
			case .RRA:
				fatalError("Not Implemented")
			case .JR_NZ_d(let displacement):
				fatalError("Not Implemented")
			case .LD_HL_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$nn_HL(let address):
				fatalError("Not Implemented")
			case .INC_HL:
				fatalError("Not Implemented")
			case .INC_H:
				fatalError("Not Implemented")
			case .DEC_H:
				fatalError("Not Implemented")
			case .LD_H_n(let immediate):
				fatalError("Not Implemented")
			case .DAA:
				fatalError("Not Implemented")
			case .JR_Z_d(let displacement):
				fatalError("Not Implemented")
			case .ADD_HL_HL:
				fatalError("Not Implemented")
			case .LD_HL_$nn(let address):
				fatalError("Not Implemented")
			case .DEC_HL:
				fatalError("Not Implemented")
			case .INC_L:
				fatalError("Not Implemented")
			case .DEC_L:
				fatalError("Not Implemented")
			case .LD_L_n(let immediate):
				fatalError("Not Implemented")
			case .CPL:
				fatalError("Not Implemented")
			case .JR_NC_d(let displacement):
				fatalError("Not Implemented")
			case .LD_SP_nn(let immediate):
				fatalError("Not Implemented")
			case .LD_$nn_A(let address):
				fatalError("Not Implemented")
			case .INC_SP:
				fatalError("Not Implemented")
			case .INC_$HL:
				fatalError("Not Implemented")
			case .DEC_$HL:
				fatalError("Not Implemented")
			case .LD_$HL_n(let immediate):
				fatalError("Not Implemented")
			case .SCF:
				fatalError("Not Implemented")
			case .JR_C_d(let displacement):
				fatalError("Not Implemented")
			case .ADD_HL_SP:
				fatalError("Not Implemented")
			case .LD_A_$nn(let address):
				fatalError("Not Implemented")
			case .DEC_SP:
				fatalError("Not Implemented")
			case .INC_A:
				fatalError("Not Implemented")
			case .DEC_A:
				fatalError("Not Implemented")
			case .LD_A_n(let immediate):
				fatalError("Not Implemented")
			case .CCF:
				fatalError("Not Implemented")
			case .LD_B_B:
				fatalError("Not Implemented")
			case .LD_B_C:
				fatalError("Not Implemented")
			case .LD_B_D:
				fatalError("Not Implemented")
			case .LD_B_E:
				fatalError("Not Implemented")
			case .LD_B_H:
				fatalError("Not Implemented")
			case .LD_B_L:
				fatalError("Not Implemented")
			case .LD_B_$HL:
				fatalError("Not Implemented")
			case .LD_B_A:
				fatalError("Not Implemented")
			case .LD_C_B:
				fatalError("Not Implemented")
			case .LD_C_C:
				fatalError("Not Implemented")
			case .LD_C_D:
				fatalError("Not Implemented")
			case .LD_C_E:
				fatalError("Not Implemented")
			case .LD_C_H:
				fatalError("Not Implemented")
			case .LD_C_L:
				fatalError("Not Implemented")
			case .LD_C_$HL:
				fatalError("Not Implemented")
			case .LD_C_A:
				fatalError("Not Implemented")
			case .LD_D_B:
				fatalError("Not Implemented")
			case .LD_D_C:
				fatalError("Not Implemented")
			case .LD_D_D:
				fatalError("Not Implemented")
			case .LD_D_E:
				fatalError("Not Implemented")
			case .LD_D_H:
				fatalError("Not Implemented")
			case .LD_D_L:
				fatalError("Not Implemented")
			case .LD_D_$HL:
				fatalError("Not Implemented")
			case .LD_D_A:
				fatalError("Not Implemented")
			case .LD_E_B:
				fatalError("Not Implemented")
			case .LD_E_C:
				fatalError("Not Implemented")
			case .LD_E_D:
				fatalError("Not Implemented")
			case .LD_E_E:
				fatalError("Not Implemented")
			case .LD_E_H:
				fatalError("Not Implemented")
			case .LD_E_L:
				fatalError("Not Implemented")
			case .LD_E_$HL:
				fatalError("Not Implemented")
			case .LD_E_A:
				fatalError("Not Implemented")
			case .LD_H_B:
				fatalError("Not Implemented")
			case .LD_H_C:
				fatalError("Not Implemented")
			case .LD_H_D:
				fatalError("Not Implemented")
			case .LD_H_E:
				fatalError("Not Implemented")
			case .LD_H_H:
				fatalError("Not Implemented")
			case .LD_H_L:
				fatalError("Not Implemented")
			case .LD_H_$HL:
				fatalError("Not Implemented")
			case .LD_H_A:
				fatalError("Not Implemented")
			case .LD_L_B:
				fatalError("Not Implemented")
			case .LD_L_C:
				fatalError("Not Implemented")
			case .LD_L_D:
				fatalError("Not Implemented")
			case .LD_L_E:
				fatalError("Not Implemented")
			case .LD_L_H:
				fatalError("Not Implemented")
			case .LD_L_L:
				fatalError("Not Implemented")
			case .LD_L_$HL:
				fatalError("Not Implemented")
			case .LD_L_A:
				fatalError("Not Implemented")
			case .LD_$HL_B:
				fatalError("Not Implemented")
			case .LD_$HL_C:
				fatalError("Not Implemented")
			case .LD_$HL_D:
				fatalError("Not Implemented")
			case .LD_$HL_E:
				fatalError("Not Implemented")
			case .LD_$HL_H:
				fatalError("Not Implemented")
			case .LD_$HL_L:
				fatalError("Not Implemented")
			case .HALT:
				fatalError("Not Implemented")
			case .LD_$HL_A:
				fatalError("Not Implemented")
			case .LD_A_B:
				fatalError("Not Implemented")
			case .LD_A_C:
				fatalError("Not Implemented")
			case .LD_A_D:
				fatalError("Not Implemented")
			case .LD_A_E:
				fatalError("Not Implemented")
			case .LD_A_H:
				fatalError("Not Implemented")
			case .LD_A_L:
				fatalError("Not Implemented")
			case .LD_A_$HL:
				fatalError("Not Implemented")
			case .LD_A_A:
				fatalError("Not Implemented")
			case .ADD_A_B:
				fatalError("Not Implemented")
			case .ADD_A_C:
				fatalError("Not Implemented")
			case .ADD_A_D:
				fatalError("Not Implemented")
			case .ADD_A_E:
				fatalError("Not Implemented")
			case .ADD_A_H:
				fatalError("Not Implemented")
			case .ADD_A_L:
				fatalError("Not Implemented")
			case .ADD_A_$HL:
				fatalError("Not Implemented")
			case .ADD_A_A:
				fatalError("Not Implemented")
			case .ADC_A_B:
				fatalError("Not Implemented")
			case .ADC_A_C:
				fatalError("Not Implemented")
			case .ADC_A_D:
				fatalError("Not Implemented")
			case .ADC_A_E:
				fatalError("Not Implemented")
			case .ADC_A_H:
				fatalError("Not Implemented")
			case .ADC_A_L:
				fatalError("Not Implemented")
			case .ADC_A_$HL:
				fatalError("Not Implemented")
			case .ADC_A_A:
				fatalError("Not Implemented")
			case .SUB_B:
				fatalError("Not Implemented")
			case .SUB_C:
				fatalError("Not Implemented")
			case .SUB_D:
				fatalError("Not Implemented")
			case .SUB_E:
				fatalError("Not Implemented")
			case .SUB_H:
				fatalError("Not Implemented")
			case .SUB_L:
				fatalError("Not Implemented")
			case .SUB_$HL:
				fatalError("Not Implemented")
			case .SUB_A:
				fatalError("Not Implemented")
			case .SBC_A_B:
				fatalError("Not Implemented")
			case .SBC_A_C:
				fatalError("Not Implemented")
			case .SBC_A_D:
				fatalError("Not Implemented")
			case .SBC_A_E:
				fatalError("Not Implemented")
			case .SBC_A_H:
				fatalError("Not Implemented")
			case .SBC_A_L:
				fatalError("Not Implemented")
			case .SBC_A_$HL:
				fatalError("Not Implemented")
			case .SBC_A_A:
				fatalError("Not Implemented")
			case .AND_B:
				fatalError("Not Implemented")
			case .AND_C:
				fatalError("Not Implemented")
			case .AND_D:
				fatalError("Not Implemented")
			case .AND_E:
				fatalError("Not Implemented")
			case .AND_H:
				fatalError("Not Implemented")
			case .AND_L:
				fatalError("Not Implemented")
			case .AND_$HL:
				fatalError("Not Implemented")
			case .AND_A:
				fatalError("Not Implemented")
			case .XOR_B:
				fatalError("Not Implemented")
			case .XOR_C:
				fatalError("Not Implemented")
			case .XOR_D:
				fatalError("Not Implemented")
			case .XOR_E:
				fatalError("Not Implemented")
			case .XOR_H:
				fatalError("Not Implemented")
			case .XOR_L:
				fatalError("Not Implemented")
			case .XOR_$HL:
				fatalError("Not Implemented")
			case .XOR_A:
				fatalError("Not Implemented")
			case .OR_B:
				fatalError("Not Implemented")
			case .OR_C:
				fatalError("Not Implemented")
			case .OR_D:
				fatalError("Not Implemented")
			case .OR_E:
				fatalError("Not Implemented")
			case .OR_H:
				fatalError("Not Implemented")
			case .OR_L:
				fatalError("Not Implemented")
			case .OR_$HL:
				fatalError("Not Implemented")
			case .OR_A:
				fatalError("Not Implemented")
			case .CP_B:
				fatalError("Not Implemented")
			case .CP_C:
				fatalError("Not Implemented")
			case .CP_D:
				fatalError("Not Implemented")
			case .CP_E:
				fatalError("Not Implemented")
			case .CP_H:
				fatalError("Not Implemented")
			case .CP_L:
				fatalError("Not Implemented")
			case .CP_$HL:
				fatalError("Not Implemented")
			case .CP_A:
				fatalError("Not Implemented")
			case .RET_NZ:
				fatalError("Not Implemented")
			case .POP_BC:
				fatalError("Not Implemented")
			case .JP_NZ_nn(let immediate):
				fatalError("Not Implemented")
			case .JP_nn(let immediate):
				fatalError("Not Implemented")
			case .CALL_NZ_nn(let immediate):
				fatalError("Not Implemented")
			case .PUSH_BC:
				fatalError("Not Implemented")
			case .ADD_A_n(let immediate):
				fatalError("Not Implemented")
			case .RST_00H:
				fatalError("Not Implemented")
			case .RET_Z:
				fatalError("Not Implemented")
			case .RET:
				fatalError("Not Implemented")
			case .JP_Z_nn(let immediate):
				fatalError("Not Implemented")
			case .CB(let opcodes):
				fatalError("Not Implemented")
			case .CALL_Z_nn(let immediate):
				fatalError("Not Implemented")
			case .CALL_nn(let immediate):
				fatalError("Not Implemented")
			case .ADC_A_n(let immediate):
				fatalError("Not Implemented")
			case .RST_08H:
				fatalError("Not Implemented")
			case .RET_NC:
				fatalError("Not Implemented")
			case .POP_DE:
				fatalError("Not Implemented")
			case .JP_NC_nn(let immediate):
				fatalError("Not Implemented")
			case .OUT_$n_A(let port):
				fatalError("Not Implemented")
			case .CALL_NC_nn(let immediate):
				fatalError("Not Implemented")
			case .PUSH_DE:
				fatalError("Not Implemented")
			case .SUB_n(let immediate):
				fatalError("Not Implemented")
			case .RST_10H:
				fatalError("Not Implemented")
			case .RET_C:
				fatalError("Not Implemented")
			case .EXX:
				fatalError("Not Implemented")
			case .JP_C_nn(let immediate):
				fatalError("Not Implemented")
			case .IN_A_$n(let port):
				fatalError("Not Implemented")
			case .CALL_C_nn(let immediate):
				fatalError("Not Implemented")
			case .DD(let opcodes):
				fatalError("Not Implemented")
			case .SBC_A_n(let immediate):
				fatalError("Not Implemented")
			case .RST_18H:
				fatalError("Not Implemented")
			case .RET_PO:
				fatalError("Not Implemented")
			case .POP_HL:
				fatalError("Not Implemented")
			case .JP_PO_nn(let immediate):
				fatalError("Not Implemented")
			case .EX_$SP_HL:
				fatalError("Not Implemented")
			case .CALL_PO_nn(let immediate):
				fatalError("Not Implemented")
			case .PUSH_HL:
				fatalError("Not Implemented")
			case .AND_n(let immediate):
				fatalError("Not Implemented")
			case .RST_20H:
				fatalError("Not Implemented")
			case .RET_PE:
				fatalError("Not Implemented")
			case .JP_$HL:
				fatalError("Not Implemented")
			case .JP_PE_nn(let immediate):
				fatalError("Not Implemented")
			case .EX_DE_HL:
				fatalError("Not Implemented")
			case .CALL_PE_nn(let immediate):
				fatalError("Not Implemented")
			case .ED(let opcodes):
				fatalError("Not Implemented")
			case .XOR_n(let immediate):
				fatalError("Not Implemented")
			case .RST_28H:
				fatalError("Not Implemented")
			case .RET_P:
				fatalError("Not Implemented")
			case .POP_AF:
				fatalError("Not Implemented")
			case .JP_P_nn(let immediate):
				fatalError("Not Implemented")
			case .DI:
				fatalError("Not Implemented")
			case .CALL_P_nn(let immediate):
				fatalError("Not Implemented")
			case .PUSH_AF:
				fatalError("Not Implemented")
			case .OR_n(let immediate):
				fatalError("Not Implemented")
			case .RST_30H:
				fatalError("Not Implemented")
			case .RET_M:
				fatalError("Not Implemented")
			case .LD_SP_HL:
				fatalError("Not Implemented")
			case .JP_M_nn(let immediate):
				fatalError("Not Implemented")
			case .EI:
				fatalError("Not Implemented")
			case .CALL_M_nn(let immediate):
				fatalError("Not Implemented")
			case .FD(let opcodes):
				fatalError("Not Implemented")
			case .CP_n(let immediate):
				fatalError("Not Implemented")
			case .RST_38H:
				fatalError("Not Implemented")
			case .unknown:
				// Unknown instructions are handled as NOP instructions, and
				// by extension do nothing.
				//
				return 4
		}
	}
}
