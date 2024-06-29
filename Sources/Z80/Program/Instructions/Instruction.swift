//
//  Instruction.swift
//  Z80
//
//  Created by Matt Cox on 06/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum Instruction {
	case NOP
	case LD_BC_nn(_ value: UInt16)
	case LD_$BC_A
	case INC_BC
	case INC_B
	case DEC_B
	case LD_B_n(_ value: UInt8)
	case RLCA
	case EX_AF_AF₁
	case ADD_HL_BC
	case LD_A_$BC
	case DEC_BC
	case INC_C
	case DEC_C
	case LD_C_n(_ value: UInt8)
	case RRCA
	case DJNZ_e(_ value: UInt8)
	case LD_DE_nn(_ value: UInt16)
	case LD_$DE_A
	case INC_DE
	case INC_D
	case DEC_D
	case LD_D_n(_ value: UInt8)
	case RLA
	case JR_e(_ value: UInt8)
	case ADD_HL_DE
	case LD_A_$DE
	case DEC_DE
	case INC_E
	case DEC_E
	case LD_E_n(_ value: UInt8)
	case RRA
	case JR_NZ_e(_ value: UInt8)
	case LD_HL_nn(_ value: UInt16)
	case LD_$nn_HL(_ value: UInt16)
	case INC_HL
	case INC_H
	case DEC_H
	case LD_H_n(_ value: UInt8)
	case DAA
	case JR_Z_e(_ value: UInt8)
	case ADD_HL_HL
	case LD_HL_$nn(_ value: UInt16)
	case DEC_HL
	case INC_L
	case DEC_L
	case LD_L_n(_ value: UInt8)
	case CPL
	case JR_NC_e(_ value: UInt8)
	case LD_SP_nn(_ value: UInt16)
	case LD_$nn_A(_ value: UInt16)
	case INC_SP
	case INC_$HL
	case DEC_$HL
	case LD_$HL_n(_ value: UInt8)
	case SCF
	case JR_C_e(_ value: UInt8)
	case ADD_HL_SP
	case LD_A_$nn(_ value: UInt16)
	case DEC_SP
	case INC_A
	case DEC_A
	case LD_A_n(_ value: UInt8)
	case CCF
	case LD_B_B
	case LD_B_C
	case LD_B_D
	case LD_B_E
	case LD_B_H
	case LD_B_L
	case LD_B_$HL
	case LD_B_A
	case LD_C_B
	case LD_C_C
	case LD_C_D
	case LD_C_E
	case LD_C_H
	case LD_C_L
	case LD_C_$HL
	case LD_C_A
	case LD_D_B
	case LD_D_C
	case LD_D_D
	case LD_D_E
	case LD_D_H
	case LD_D_L
	case LD_D_$HL
	case LD_D_A
	case LD_E_B
	case LD_E_C
	case LD_E_D
	case LD_E_E
	case LD_E_H
	case LD_E_L
	case LD_E_$HL
	case LD_E_A
	case LD_H_B
	case LD_H_C
	case LD_H_D
	case LD_H_E
	case LD_H_H
	case LD_H_L
	case LD_H_$HL
	case LD_H_A
	case LD_L_B
	case LD_L_C
	case LD_L_D
	case LD_L_E
	case LD_L_H
	case LD_L_L
	case LD_L_$HL
	case LD_L_A
	case LD_$HL_B
	case LD_$HL_C
	case LD_$HL_D
	case LD_$HL_E
	case LD_$HL_H
	case LD_$HL_L
	case HALT
	case LD_$HL_A
	case LD_A_B
	case LD_A_C
	case LD_A_D
	case LD_A_E
	case LD_A_H
	case LD_A_L
	case LD_A_$HL
	case LD_A_A
	case ADD_A_B
	case ADD_A_C
	case ADD_A_D
	case ADD_A_E
	case ADD_A_H
	case ADD_A_L
	case ADD_A_$HL
	case ADD_A_A
	case ADC_A_B
	case ADC_A_C
	case ADC_A_D
	case ADC_A_E
	case ADC_A_H
	case ADC_A_L
	case ADC_A_$HL
	case ADC_A_A
	case SUB_B
	case SUB_C
	case SUB_D
	case SUB_E
	case SUB_H
	case SUB_L
	case SUB_$HL
	case SUB_A
	case SBC_A_B
	case SBC_A_C
	case SBC_A_D
	case SBC_A_E
	case SBC_A_H
	case SBC_A_L
	case SBC_A_$HL
	case SBC_A_A
	case AND_B
	case AND_C
	case AND_D
	case AND_E
	case AND_H
	case AND_L
	case AND_$HL
	case AND_A
	case XOR_B
	case XOR_C
	case XOR_D
	case XOR_E
	case XOR_H
	case XOR_L
	case XOR_$HL
	case XOR_A
	case OR_B
	case OR_C
	case OR_D
	case OR_E
	case OR_H
	case OR_L
	case OR_$HL
	case OR_A
	case CP_B
	case CP_C
	case CP_D
	case CP_E
	case CP_H
	case CP_L
	case CP_$HL
	case CP_A
	case RET_NZ
	case POP_BC
	case JP_NZ_nn(_ value: UInt16)
	case JP_nn(_ value: UInt16)
	case CALL_NZ_nn(_ value: UInt16)
	case PUSH_BC
	case ADD_A_n(_ value: UInt8)
	case RST_0
	case RET_Z
	case RET
	case JP_Z_nn(_ value: UInt16)
	case CB(_ instruction: BitInstruction)
	case CALL_Z_nn(_ value: UInt16)
	case CALL_nn(_ value: UInt16)
	case ADC_A_n(_ value: UInt8)
	case RST_8
	case RET_NC
	case POP_DE
	case JP_NC_nn(_ value: UInt16)
	case OUT_$n_A(_ value: UInt8)
	case CALL_NC_nn(_ value: UInt16)
	case PUSH_DE
	case SUB_n(_ value: UInt8)
	case RST_10
	case RET_C
	case EXX
	case JP_C_nn(_ value: UInt16)
	case IN_A_$n(_ value: UInt8)
	case CALL_C_nn(_ value: UInt16)
	case DD(_ instruction: IXInstruction)
	case SBC_A_n(_ value: UInt8)
	case RST_18
	case RET_PO
	case POP_HL
	case JP_PO_nn(_ value: UInt16)
	case EX_$SP_HL
	case CALL_PO_nn(_ value: UInt16)
	case PUSH_HL
	case AND_n(_ value: UInt8)
	case RST_20
	case RET_PE
	case JP_$HL
	case JP_PE_nn(_ value: UInt16)
	case EX_DE_HL
	case CALL_PE_nn(_ value: UInt16)
	case ED(_ instruction: ExtendedInstruction)
	case XOR_n(_ value: UInt8)
	case RST_28
	case RET_P
	case POP_AF
	case JP_P_nn(_ value: UInt16)
	case DI
	case CALL_P_nn(_ value: UInt16)
	case PUSH_AF
	case OR_n(_ value: UInt8)
	case RST_30
	case RET_M
	case LD_SP_HL
	case JP_M_nn(_ value: UInt16)
	case EI
	case CALL_M_nn(_ value: UInt16)
	case FD(_ instruction: IYInstruction)
	case CP_n(_ value: UInt8)
	case RST_38
	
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
				assertionFailure("Unexpected byte")
				self = .NOP
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .NOP:
				return [0x00]
			case .LD_BC_nn(let value):
				return [0x01, value.high, value.low]
			case .LD_$BC_A:
				return [0x02]
			case .INC_BC:
				return [0x03]
			case .INC_B:
				return [0x04]
			case .DEC_B:
				return [0x05]
			case .LD_B_n(let value):
				return [0x06, value]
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
			case .LD_C_n(let value):
				return [0x0E, value]
			case .RRCA:
				return [0x0F]
			case .DJNZ_e(let value):
				return [0x10, value]
			case .LD_DE_nn(let value):
				return [0x11, value.high, value.low]
			case .LD_$DE_A:
				return [0x12]
			case .INC_DE:
				return [0x13]
			case .INC_D:
				return [0x14]
			case .DEC_D:
				return [0x15]
			case .LD_D_n(let value):
				return [0x16, value]
			case .RLA:
				return [0x17]
			case .JR_e(let value):
				return [0x18, value]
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
			case .LD_E_n(let value):
				return [0x1E, value]
			case .RRA:
				return [0x1F]
			case .JR_NZ_e(let value):
				return [0x20, value]
			case .LD_HL_nn(let value):
				return [0x21, value.high, value.low]
			case .LD_$nn_HL(let value):
				return [0x22, value.high, value.low]
			case .INC_HL:
				return [0x23]
			case .INC_H:
				return [0x24]
			case .DEC_H:
				return [0x25]
			case .LD_H_n(let value):
				return [0x26, value]
			case .DAA:
				return [0x27]
			case .JR_Z_e(let value):
				return [0x28, value]
			case .ADD_HL_HL:
				return [0x29]
			case .LD_HL_$nn(let value):
				return [0x2A, value.high, value.low]
			case .DEC_HL:
				return [0x2B]
			case .INC_L:
				return [0x2C]
			case .DEC_L:
				return [0x2D]
			case .LD_L_n(let value):
				return [0x2E, value]
			case .CPL:
				return [0x2F]
			case .JR_NC_e(let value):
				return [0x30, value]
			case .LD_SP_nn(let value):
				return [0x31, value.high, value.low]
			case .LD_$nn_A(let value):
				return [0x32, value.high, value.low]
			case .INC_SP:
				return [0x33]
			case .INC_$HL:
				return [0x34]
			case .DEC_$HL:
				return [0x35]
			case .LD_$HL_n(let value):
				return [0x36, value]
			case .SCF:
				return [0x37]
			case .JR_C_e(let value):
				return [0x38, value]
			case .ADD_HL_SP:
				return [0x39]
			case .LD_A_$nn(let value):
				return [0x3A, value.high, value.low]
			case .DEC_SP:
				return [0x3B]
			case .INC_A:
				return [0x3C]
			case .DEC_A:
				return [0x3D]
			case .LD_A_n(let value):
				return [0x3E, value]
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
			case .JP_NZ_nn(let value):
				return [0xC2, value.high, value.low]
			case .JP_nn(let value):
				return [0xC3, value.high, value.low]
			case .CALL_NZ_nn(let value):
				return [0xC4, value.high, value.low]
			case .PUSH_BC:
				return [0xC5]
			case .ADD_A_n(let value):
				return [0xC6, value]
			case .RST_0:
				return [0xC7]
			case .RET_Z:
				return [0xC8]
			case .RET:
				return [0xC9]
			case .JP_Z_nn(let value):
				return [0xCA, value.high, value.low]
			case .CB(let instruction):
				return [0xCB] + instruction.bytes
			case .CALL_Z_nn(let value):
				return [0xCC, value.high, value.low]
			case .CALL_nn(let value):
				return [0xCD, value.high, value.low]
			case .ADC_A_n(let value):
				return [0xCE, value]
			case .RST_8:
				return [0xCF]
			case .RET_NC:
				return [0xD0]
			case .POP_DE:
				return [0xD1]
			case .JP_NC_nn(let value):
				return [0xD2, value.high, value.low]
			case .OUT_$n_A(let value):
				return [0xD3, value]
			case .CALL_NC_nn(let value):
				return [0xD4, value.high, value.low]
			case .PUSH_DE:
				return [0xD5]
			case .SUB_n(let value):
				return [0xD6, value]
			case .RST_10:
				return [0xD7]
			case .RET_C:
				return [0xD8]
			case .EXX:
				return [0xD9]
			case .JP_C_nn(let value):
				return [0xDA, value.high, value.low]
			case .IN_A_$n(let value):
				return [0xDB, value]
			case .CALL_C_nn(let value):
				return [0xDC, value.high, value.low]
			case .DD(let instruction):
				return [0xDD] + instruction.bytes
			case .SBC_A_n(let value):
				return [0xDE, value]
			case .RST_18:
				return [0xDF]
			case .RET_PO:
				return [0xE0]
			case .POP_HL:
				return [0xE1]
			case .JP_PO_nn(let value):
				return [0xE2, value.high, value.low]
			case .EX_$SP_HL:
				return [0xE3]
			case .CALL_PO_nn(let value):
				return [0xE4, value.high, value.low]
			case .PUSH_HL:
				return [0xE5]
			case .AND_n(let value):
				return [0xE6, value]
			case .RST_20:
				return [0xE7]
			case .RET_PE:
				return [0xE8]
			case .JP_$HL:
				return [0xE9]
			case .JP_PE_nn(let value):
				return [0xEA, value.high, value.low]
			case .EX_DE_HL:
				return [0xEB]
			case .CALL_PE_nn(let value):
				return [0xEC, value.high, value.low]
			case .ED(let instruction):
				return [0xED] + instruction.bytes
			case .XOR_n(let value):
				return [0xEE, value]
			case .RST_28:
				return [0xEF]
			case .RET_P:
				return [0xF0]
			case .POP_AF:
				return [0xF1]
			case .JP_P_nn(let value):
				return [0xF2, value.high, value.low]
			case .DI:
				return [0xF3]
			case .CALL_P_nn(let value):
				return [0xF4, value.high, value.low]
			case .PUSH_AF:
				return [0xF5]
			case .OR_n(let value):
				return [0xF6, value]
			case .RST_30:
				return [0xF7]
			case .RET_M:
				return [0xF8]
			case .LD_SP_HL:
				return [0xF9]
			case .JP_M_nn(let value):
				return [0xFA, value.high, value.low]
			case .EI:
				return [0xFB]
			case .CALL_M_nn(let value):
				return [0xFC, value.high, value.low]
			case .FD(let instruction):
				return [0xFD] + instruction.bytes
			case .CP_n(let value):
				return [0xFE, value]
			case .RST_38:
				return [0xFF]
			case .unknown(let byte):
				return [byte]
		}
	}

	public var description: String {
		switch self {
			case .NOP:
				return "No operation"
			case .LD_BC_nn:
				return "Load 16-bit immediate into BC"
			case .LD_$BC_A:
				return "Store A into memory pointed to by BC"
			case .INC_BC:
				return "Increment BC"
			case .INC_B:
				return "Increment B"
			case .DEC_B:
				return "Decrement B"
			case .LD_B_n:
				return "Load 8-bit immediate into B"
			case .RLCA:
				return "Rotate A left"
			case .EX_AF_AF₁:
				return "Swap AF with AF'"
			case .ADD_HL_BC:
				return "Add BC to HL"
			case .LD_A_$BC:
				return "Load A from memory pointed to by BC"
			case .DEC_BC:
				return "Decrement BC"
			case .INC_C:
				return "Increment C"
			case .DEC_C:
				return "Decrement C"
			case .LD_C_n:
				return "Load 8-bit immediate into C"
			case .RRCA:
				return "Rotate A right"
			case .DJNZ_e:
				return "Decrement B and jump if not zero"
			case .LD_DE_nn:
				return "Load 16-bit immediate into DE"
			case .LD_$DE_A:
				return "Store A into memory pointed to by DE"
			case .INC_DE:
				return "Increment DE"
			case .INC_D:
				return "Increment D"
			case .DEC_D:
				return "Decrement D"
			case .LD_D_n:
				return "Load 8-bit immediate into D"
			case .RLA:
				return "Rotate A left through carry"
			case .JR_e:
				return "Relative jump by signed immediate"
			case .ADD_HL_DE:
				return "Add DE to HL"
			case .LD_A_$DE:
				return "Load A from memory pointed to by DE"
			case .DEC_DE:
				return "Decrement DE"
			case .INC_E:
				return "Increment E"
			case .DEC_E:
				return "Decrement E"
			case .LD_E_n:
				return "Load 8-bit immediate into E"
			case .RRA:
				return "Rotate A right through carry"
			case .JR_NZ_e:
				return "Relative jump by signed immediate if not zero"
			case .LD_HL_nn:
				return "Load 16-bit immediate into HL"
			case .LD_$nn_HL:
				return "Store HL into memory at immediate address"
			case .INC_HL:
				return "Increment HL"
			case .INC_H:
				return "Increment H"
			case .DEC_H:
				return "Decrement H"
			case .LD_H_n:
				return "Load 8-bit immediate into H"
			case .DAA:
				return "Decimal adjust A"
			case .JR_Z_e:
				return "Relative jump by signed immediate if zero"
			case .ADD_HL_HL:
				return "Add HL to HL"
			case .LD_HL_$nn:
				return "Load HL from memory at immediate address"
			case .DEC_HL:
				return "Decrement HL"
			case .INC_L:
				return "Increment L"
			case .DEC_L:
				return "Decrement L"
			case .LD_L_n:
				return "Load 8-bit immediate into L"
			case .CPL:
				return "Complement A"
			case .JR_NC_e:
				return "Relative jump by signed immediate if no carry"
			case .LD_SP_nn:
				return "Load 16-bit immediate into SP"
			case .LD_$nn_A:
				return "Store A into memory at immediate address"
			case .INC_SP:
				return "Increment SP"
			case .INC_$HL:
				return "Increment value pointed by HL"
			case .DEC_$HL:
				return "Decrement value pointed by HL"
			case .LD_$HL_n:
				return "Load 8-bit immediate into memory pointed by HL"
			case .SCF:
				return "Set carry flag"
			case .JR_C_e:
				return "Relative jump by signed immediate if carry"
			case .ADD_HL_SP:
				return "Add SP to HL"
			case .LD_A_$nn:
				return "Load A from memory at immediate address"
			case .DEC_SP:
				return "Decrement SP"
			case .INC_A:
				return "Increment A"
			case .DEC_A:
				return "Decrement A"
			case .LD_A_n:
				return "Load 8-bit immediate into A"
			case .CCF:
				return "Complement carry flag"
			case .LD_B_B:
				return "Load B into B"
			case .LD_B_C:
				return "Load C into B"
			case .LD_B_D:
				return "Load D into B"
			case .LD_B_E:
				return "Load E into B"
			case .LD_B_H:
				return "Load H into B"
			case .LD_B_L:
				return "Load L into B"
			case .LD_B_$HL:
				return "Load (HL) into B"
			case .LD_B_A:
				return "Load A into B"
			case .LD_C_B:
				return "Load B into C"
			case .LD_C_C:
				return "Load C into C"
			case .LD_C_D:
				return "Load D into C"
			case .LD_C_E:
				return "Load E into C"
			case .LD_C_H:
				return "Load H into C"
			case .LD_C_L:
				return "Load L into C"
			case .LD_C_$HL:
				return "Load (HL) into C"
			case .LD_C_A:
				return "Load A into C"
			case .LD_D_B:
				return "Load B into D"
			case .LD_D_C:
				return "Load C into D"
			case .LD_D_D:
				return "Load D into D"
			case .LD_D_E:
				return "Load E into D"
			case .LD_D_H:
				return "Load H into D"
			case .LD_D_L:
				return "Load L into D"
			case .LD_D_$HL:
				return "Load (HL) into D"
			case .LD_D_A:
				return "Load A into D"
			case .LD_E_B:
				return "Load B into E"
			case .LD_E_C:
				return "Load C into E"
			case .LD_E_D:
				return "Load D into E"
			case .LD_E_E:
				return "Load E into E"
			case .LD_E_H:
				return "Load H into E"
			case .LD_E_L:
				return "Load L into E"
			case .LD_E_$HL:
				return "Load (HL) into E"
			case .LD_E_A:
				return "Load A into E"
			case .LD_H_B:
				return "Load B into H"
			case .LD_H_C:
				return "Load C into H"
			case .LD_H_D:
				return "Load D into H"
			case .LD_H_E:
				return "Load E into H"
			case .LD_H_H:
				return "Load H into H"
			case .LD_H_L:
				return "Load L into H"
			case .LD_H_$HL:
				return "Load (HL) into H"
			case .LD_H_A:
				return "Load A into H"
			case .LD_L_B:
				return "Load B into L"
			case .LD_L_C:
				return "Load C into L"
			case .LD_L_D:
				return "Load D into L"
			case .LD_L_E:
				return "Load E into L"
			case .LD_L_H:
				return "Load H into L"
			case .LD_L_L:
				return "Load L into L"
			case .LD_L_$HL:
				return "Load (HL) into L"
			case .LD_L_A:
				return "Load A into L"
			case .LD_$HL_B:
				return "Load B into (HL)"
			case .LD_$HL_C:
				return "Load C into (HL)"
			case .LD_$HL_D:
				return "Load D into (HL)"
			case .LD_$HL_E:
				return "Load E into (HL)"
			case .LD_$HL_H:
				return "Load H into (HL)"
			case .LD_$HL_L:
				return "Load L into (HL)"
			case .HALT:
				return "Halt"
			case .LD_$HL_A:
				return "Load A into (HL)"
			case .LD_A_B:
				return "Load B into A"
			case .LD_A_C:
				return "Load C into A"
			case .LD_A_D:
				return "Load D into A"
			case .LD_A_E:
				return "Load E into A"
			case .LD_A_H:
				return "Load H into A"
			case .LD_A_L:
				return "Load L into A"
			case .LD_A_$HL:
				return "Load (HL) into A"
			case .LD_A_A:
				return "Load A into A"
			case .ADD_A_B:
				return "Add B to A"
			case .ADD_A_C:
				return "Add C to A"
			case .ADD_A_D:
				return "Add D to A"
			case .ADD_A_E:
				return "Add E to A"
			case .ADD_A_H:
				return "Add H to A"
			case .ADD_A_L:
				return "Add L to A"
			case .ADD_A_$HL:
				return "Add (HL) to A"
			case .ADD_A_A:
				return "Add A to A"
			case .ADC_A_B:
				return "Add B and carry to A"
			case .ADC_A_C:
				return "Add C and carry to A"
			case .ADC_A_D:
				return "Add D and carry to A"
			case .ADC_A_E:
				return "Add E and carry to A"
			case .ADC_A_H:
				return "Add H and carry to A"
			case .ADC_A_L:
				return "Add L and carry to A"
			case .ADC_A_$HL:
				return "Add (HL) and carry to A"
			case .ADC_A_A:
				return "Add A and carry to A"
			case .SUB_B:
				return "Subtract B from A"
			case .SUB_C:
				return "Subtract C from A"
			case .SUB_D:
				return "Subtract D from A"
			case .SUB_E:
				return "Subtract E from A"
			case .SUB_H:
				return "Subtract H from A"
			case .SUB_L:
				return "Subtract L from A"
			case .SUB_$HL:
				return "Subtract (HL) from A"
			case .SUB_A:
				return "Subtract A from A"
			case .SBC_A_B:
				return "Subtract B and carry from A"
			case .SBC_A_C:
				return "Subtract C and carry from A"
			case .SBC_A_D:
				return "Subtract D and carry from A"
			case .SBC_A_E:
				return "Subtract E and carry from A"
			case .SBC_A_H:
				return "Subtract H and carry from A"
			case .SBC_A_L:
				return "Subtract L and carry from A"
			case .SBC_A_$HL:
				return "Subtract (HL) and carry from A"
			case .SBC_A_A:
				return "Subtract A and carry from A"
			case .AND_B:
				return "Logical AND B with A"
			case .AND_C:
				return "Logical AND C with A"
			case .AND_D:
				return "Logical AND D with A"
			case .AND_E:
				return "Logical AND E with A"
			case .AND_H:
				return "Logical AND H with A"
			case .AND_L:
				return "Logical AND L with A"
			case .AND_$HL:
				return "Logical AND (HL) with A"
			case .AND_A:
				return "Logical AND A with A"
			case .XOR_B:
				return "Logical XOR B with A"
			case .XOR_C:
				return "Logical XOR C with A"
			case .XOR_D:
				return "Logical XOR D with A"
			case .XOR_E:
				return "Logical XOR E with A"
			case .XOR_H:
				return "Logical XOR H with A"
			case .XOR_L:
				return "Logical XOR L with A"
			case .XOR_$HL:
				return "Logical XOR (HL) with A"
			case .XOR_A:
				return "Logical XOR A with A"
			case .OR_B:
				return "Logical OR B with A"
			case .OR_C:
				return "Logical OR C with A"
			case .OR_D:
				return "Logical OR D with A"
			case .OR_E:
				return "Logical OR E with A"
			case .OR_H:
				return "Logical OR H with A"
			case .OR_L:
				return "Logical OR L with A"
			case .OR_$HL:
				return "Logical OR (HL) with A"
			case .OR_A:
				return "Logical OR A with A"
			case .CP_B:
				return "Compare B with A"
			case .CP_C:
				return "Compare C with A"
			case .CP_D:
				return "Compare D with A"
			case .CP_E:
				return "Compare E with A"
			case .CP_H:
				return "Compare H with A"
			case .CP_L:
				return "Compare L with A"
			case .CP_$HL:
				return "Compare (HL) with A"
			case .CP_A:
				return "Compare A with A"
			case .RET_NZ:
				return "Return if not zero"
			case .POP_BC:
				return "Pop BC from stack"
			case .JP_NZ_nn:
				return "Jump to address if not zero"
			case .JP_nn:
				return "Jump to address"
			case .CALL_NZ_nn:
				return "Call subroutine if not zero"
			case .PUSH_BC:
				return "Push BC onto stack"
			case .ADD_A_n:
				return "Add 8-bit immediate to A"
			case .RST_0:
				return "Restart to address 0x00"
			case .RET_Z:
				return "Return if zero"
			case .RET:
				return "Return"
			case .JP_Z_nn:
				return "Jump to address if zero"
			case .CB:
				return "CB prefix"
			case .CALL_Z_nn:
				return "Call subroutine if zero"
			case .CALL_nn:
				return "Call subroutine"
			case .ADC_A_n:
				return "Add 8-bit immediate and carry to A"
			case .RST_8:
				return "Restart to address 0x08"
			case .RET_NC:
				return "Return if no carry"
			case .POP_DE:
				return "Pop DE from stack"
			case .JP_NC_nn:
				return "Jump to address if no carry"
			case .OUT_$n_A:
				return "Output A to port (n)"
			case .CALL_NC_nn:
				return "Call subroutine if no carry"
			case .PUSH_DE:
				return "Push DE onto stack"
			case .SUB_n:
				return "Subtract 8-bit immediate from A"
			case .RST_10:
				return "Restart to address 0x10"
			case .RET_C:
				return "Return if carry"
			case .EXX:
				return "Exchange DE, HL with shadow registers"
			case .JP_C_nn:
				return "Jump to address if carry"
			case .IN_A_$n:
				return "Input to A from port (n)"
			case .CALL_C_nn:
				return "Call subroutine if carry"
			case .DD:
				return "DD prefix"
			case .SBC_A_n:
				return "Subtract 8-bit immediate and carry from A"
			case .RST_18:
				return "Restart to address 0x18"
			case .RET_PO:
				return "Return if parity odd"
			case .POP_HL:
				return "Pop HL from stack"
			case .JP_PO_nn:
				return "Jump to address if parity odd"
			case .EX_$SP_HL:
				return "Exchange HL with value at (SP)"
			case .CALL_PO_nn:
				return "Call subroutine if parity odd"
			case .PUSH_HL:
				return "Push HL onto stack"
			case .AND_n:
				return "Logical AND 8-bit immediate with A"
			case .RST_20:
				return "Restart to address 0x20"
			case .RET_PE:
				return "Return if parity even"
			case .JP_$HL:
				return "Jump to address contained in HL"
			case .JP_PE_nn:
				return "Jump to address if parity even"
			case .EX_DE_HL:
				return "Exchange DE with HL"
			case .CALL_PE_nn:
				return "Call subroutine if parity even"
			case .ED:
				return "ED prefix"
			case .XOR_n:
				return "Logical XOR 8-bit immediate with A"
			case .RST_28:
				return "Restart to address 0x28"
			case .RET_P:
				return "Return if positive"
			case .POP_AF:
				return "Pop AF from stack"
			case .JP_P_nn:
				return "Jump to address if positive"
			case .DI:
				return "Disable interrupts"
			case .CALL_P_nn:
				return "Call subroutine if positive"
			case .PUSH_AF:
				return "Push AF onto stack"
			case .OR_n:
				return "Logical OR 8-bit immediate with A"
			case .RST_30:
				return "Restart to address 0x30"
			case .RET_M:
				return "Return if minus"
			case .LD_SP_HL:
				return "Load SP with HL"
			case .JP_M_nn:
				return "Jump to address if minus"
			case .EI:
				return "Enable interrupts"
			case .CALL_M_nn:
				return "Call subroutine if minus"
			case .FD:
				return "FD prefix"
			case .CP_n:
				return "Compare 8-bit immediate with A"
			case .RST_38:
				return "Restart to address 0x38"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
		switch self {
			case .NOP:
				return "NOP"
			case .LD_BC_nn:
				return "LD BC,nn"
			case .LD_$BC_A:
				return "LD (BC),A"
			case .INC_BC:
				return "INC BC"
			case .INC_B:
				return "INC B"
			case .DEC_B:
				return "DEC B"
			case .LD_B_n:
				return "LD B,n"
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
			case .LD_C_n:
				return "LD C,n"
			case .RRCA:
				return "RRCA"
			case .DJNZ_e:
				return "DJNZ e"
			case .LD_DE_nn:
				return "LD DE,nn"
			case .LD_$DE_A:
				return "LD (DE),A"
			case .INC_DE:
				return "INC DE"
			case .INC_D:
				return "INC D"
			case .DEC_D:
				return "DEC D"
			case .LD_D_n:
				return "LD D,n"
			case .RLA:
				return "RLA"
			case .JR_e:
				return "JR e"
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
			case .LD_E_n:
				return "LD E,n"
			case .RRA:
				return "RRA"
			case .JR_NZ_e:
				return "JR NZ,e"
			case .LD_HL_nn:
				return "LD HL,nn"
			case .LD_$nn_HL:
				return "LD (nn),HL"
			case .INC_HL:
				return "INC HL"
			case .INC_H:
				return "INC H"
			case .DEC_H:
				return "DEC H"
			case .LD_H_n:
				return "LD H,n"
			case .DAA:
				return "DAA"
			case .JR_Z_e:
				return "JR Z,e"
			case .ADD_HL_HL:
				return "ADD HL,HL"
			case .LD_HL_$nn:
				return "LD HL,(nn)"
			case .DEC_HL:
				return "DEC HL"
			case .INC_L:
				return "INC L"
			case .DEC_L:
				return "DEC L"
			case .LD_L_n:
				return "LD L,n"
			case .CPL:
				return "CPL"
			case .JR_NC_e:
				return "JR NC,e"
			case .LD_SP_nn:
				return "LD SP,nn"
			case .LD_$nn_A:
				return "LD (nn),A"
			case .INC_SP:
				return "INC SP"
			case .INC_$HL:
				return "INC (HL)"
			case .DEC_$HL:
				return "DEC (HL)"
			case .LD_$HL_n:
				return "LD (HL),n"
			case .SCF:
				return "SCF"
			case .JR_C_e:
				return "JR C,e"
			case .ADD_HL_SP:
				return "ADD HL,SP"
			case .LD_A_$nn:
				return "LD A,(nn)"
			case .DEC_SP:
				return "DEC SP"
			case .INC_A:
				return "INC A"
			case .DEC_A:
				return "DEC A"
			case .LD_A_n:
				return "LD A,n"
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
			case .JP_NZ_nn:
				return "JP NZ,nn"
			case .JP_nn:
				return "JP nn"
			case .CALL_NZ_nn:
				return "CALL NZ,nn"
			case .PUSH_BC:
				return "PUSH BC"
			case .ADD_A_n:
				return "ADD A,n"
			case .RST_0:
				return "RST 0"
			case .RET_Z:
				return "RET Z"
			case .RET:
				return "RET"
			case .JP_Z_nn:
				return "JP Z,nn"
			case .CB(let instruction):
				return "CB" + " " + instruction.mnemonic
			case .CALL_Z_nn:
				return "CALL Z,nn"
			case .CALL_nn:
				return "CALL nn"
			case .ADC_A_n:
				return "ADC A,n"
			case .RST_8:
				return "RST 8"
			case .RET_NC:
				return "RET NC"
			case .POP_DE:
				return "POP DE"
			case .JP_NC_nn:
				return "JP NC,nn"
			case .OUT_$n_A:
				return "OUT (n),A"
			case .CALL_NC_nn:
				return "CALL NC,nn"
			case .PUSH_DE:
				return "PUSH DE"
			case .SUB_n:
				return "SUB n"
			case .RST_10:
				return "RST 10"
			case .RET_C:
				return "RET C"
			case .EXX:
				return "EXX"
			case .JP_C_nn:
				return "JP C,nn"
			case .IN_A_$n:
				return "IN A,(n)"
			case .CALL_C_nn:
				return "CALL C,nn"
			case .DD(let instruction):
				return "DD" + " " + instruction.mnemonic
			case .SBC_A_n:
				return "SBC A,n"
			case .RST_18:
				return "RST 18"
			case .RET_PO:
				return "RET PO"
			case .POP_HL:
				return "POP HL"
			case .JP_PO_nn:
				return "JP PO,nn"
			case .EX_$SP_HL:
				return "EX (SP),HL"
			case .CALL_PO_nn:
				return "CALL PO,nn"
			case .PUSH_HL:
				return "PUSH HL"
			case .AND_n:
				return "AND n"
			case .RST_20:
				return "RST 20"
			case .RET_PE:
				return "RET PE"
			case .JP_$HL:
				return "JP (HL)"
			case .JP_PE_nn:
				return "JP PE,nn"
			case .EX_DE_HL:
				return "EX DE,HL"
			case .CALL_PE_nn:
				return "CALL PE,nn"
			case .ED(let instruction):
				return "ED" + " " + instruction.mnemonic
			case .XOR_n:
				return "XOR n"
			case .RST_28:
				return "RST 28"
			case .RET_P:
				return "RET P"
			case .POP_AF:
				return "POP AF"
			case .JP_P_nn:
				return "JP P,nn"
			case .DI:
				return "DI"
			case .CALL_P_nn:
				return "CALL P,nn"
			case .PUSH_AF:
				return "PUSH AF"
			case .OR_n:
				return "OR n"
			case .RST_30:
				return "RST 30"
			case .RET_M:
				return "RET M"
			case .LD_SP_HL:
				return "LD SP,HL"
			case .JP_M_nn:
				return "JP M,nn"
			case .EI:
				return "EI"
			case .CALL_M_nn:
				return "CALL M,nn"
			case .FD(let instruction):
				return "FD" + " " + instruction.mnemonic
			case .CP_n:
				return "CP n"
			case .RST_38:
				return "RST 38"
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .NOP:
				return 1
			case .LD_BC_nn:
				return 3
			case .LD_$BC_A:
				return 1
			case .INC_BC:
				return 1
			case .INC_B:
				return 1
			case .DEC_B:
				return 1
			case .LD_B_n:
				return 2
			case .RLCA:
				return 1
			case .EX_AF_AF₁:
				return 1
			case .ADD_HL_BC:
				return 1
			case .LD_A_$BC:
				return 1
			case .DEC_BC:
				return 1
			case .INC_C:
				return 1
			case .DEC_C:
				return 1
			case .LD_C_n:
				return 2
			case .RRCA:
				return 1
			case .DJNZ_e:
				return 2
			case .LD_DE_nn:
				return 3
			case .LD_$DE_A:
				return 1
			case .INC_DE:
				return 1
			case .INC_D:
				return 1
			case .DEC_D:
				return 1
			case .LD_D_n:
				return 2
			case .RLA:
				return 1
			case .JR_e:
				return 2
			case .ADD_HL_DE:
				return 1
			case .LD_A_$DE:
				return 1
			case .DEC_DE:
				return 1
			case .INC_E:
				return 1
			case .DEC_E:
				return 1
			case .LD_E_n:
				return 2
			case .RRA:
				return 1
			case .JR_NZ_e:
				return 2
			case .LD_HL_nn:
				return 3
			case .LD_$nn_HL:
				return 3
			case .INC_HL:
				return 1
			case .INC_H:
				return 1
			case .DEC_H:
				return 1
			case .LD_H_n:
				return 2
			case .DAA:
				return 1
			case .JR_Z_e:
				return 2
			case .ADD_HL_HL:
				return 1
			case .LD_HL_$nn:
				return 3
			case .DEC_HL:
				return 1
			case .INC_L:
				return 1
			case .DEC_L:
				return 1
			case .LD_L_n:
				return 2
			case .CPL:
				return 1
			case .JR_NC_e:
				return 2
			case .LD_SP_nn:
				return 3
			case .LD_$nn_A:
				return 3
			case .INC_SP:
				return 1
			case .INC_$HL:
				return 1
			case .DEC_$HL:
				return 1
			case .LD_$HL_n:
				return 2
			case .SCF:
				return 1
			case .JR_C_e:
				return 2
			case .ADD_HL_SP:
				return 1
			case .LD_A_$nn:
				return 3
			case .DEC_SP:
				return 1
			case .INC_A:
				return 1
			case .DEC_A:
				return 1
			case .LD_A_n:
				return 2
			case .CCF:
				return 1
			case .LD_B_B:
				return 1
			case .LD_B_C:
				return 1
			case .LD_B_D:
				return 1
			case .LD_B_E:
				return 1
			case .LD_B_H:
				return 1
			case .LD_B_L:
				return 1
			case .LD_B_$HL:
				return 1
			case .LD_B_A:
				return 1
			case .LD_C_B:
				return 1
			case .LD_C_C:
				return 1
			case .LD_C_D:
				return 1
			case .LD_C_E:
				return 1
			case .LD_C_H:
				return 1
			case .LD_C_L:
				return 1
			case .LD_C_$HL:
				return 1
			case .LD_C_A:
				return 1
			case .LD_D_B:
				return 1
			case .LD_D_C:
				return 1
			case .LD_D_D:
				return 1
			case .LD_D_E:
				return 1
			case .LD_D_H:
				return 1
			case .LD_D_L:
				return 1
			case .LD_D_$HL:
				return 1
			case .LD_D_A:
				return 1
			case .LD_E_B:
				return 1
			case .LD_E_C:
				return 1
			case .LD_E_D:
				return 1
			case .LD_E_E:
				return 1
			case .LD_E_H:
				return 1
			case .LD_E_L:
				return 1
			case .LD_E_$HL:
				return 1
			case .LD_E_A:
				return 1
			case .LD_H_B:
				return 1
			case .LD_H_C:
				return 1
			case .LD_H_D:
				return 1
			case .LD_H_E:
				return 1
			case .LD_H_H:
				return 1
			case .LD_H_L:
				return 1
			case .LD_H_$HL:
				return 1
			case .LD_H_A:
				return 1
			case .LD_L_B:
				return 1
			case .LD_L_C:
				return 1
			case .LD_L_D:
				return 1
			case .LD_L_E:
				return 1
			case .LD_L_H:
				return 1
			case .LD_L_L:
				return 1
			case .LD_L_$HL:
				return 1
			case .LD_L_A:
				return 1
			case .LD_$HL_B:
				return 1
			case .LD_$HL_C:
				return 1
			case .LD_$HL_D:
				return 1
			case .LD_$HL_E:
				return 1
			case .LD_$HL_H:
				return 1
			case .LD_$HL_L:
				return 1
			case .HALT:
				return 1
			case .LD_$HL_A:
				return 1
			case .LD_A_B:
				return 1
			case .LD_A_C:
				return 1
			case .LD_A_D:
				return 1
			case .LD_A_E:
				return 1
			case .LD_A_H:
				return 1
			case .LD_A_L:
				return 1
			case .LD_A_$HL:
				return 1
			case .LD_A_A:
				return 1
			case .ADD_A_B:
				return 1
			case .ADD_A_C:
				return 1
			case .ADD_A_D:
				return 1
			case .ADD_A_E:
				return 1
			case .ADD_A_H:
				return 1
			case .ADD_A_L:
				return 1
			case .ADD_A_$HL:
				return 1
			case .ADD_A_A:
				return 1
			case .ADC_A_B:
				return 1
			case .ADC_A_C:
				return 1
			case .ADC_A_D:
				return 1
			case .ADC_A_E:
				return 1
			case .ADC_A_H:
				return 1
			case .ADC_A_L:
				return 1
			case .ADC_A_$HL:
				return 1
			case .ADC_A_A:
				return 1
			case .SUB_B:
				return 1
			case .SUB_C:
				return 1
			case .SUB_D:
				return 1
			case .SUB_E:
				return 1
			case .SUB_H:
				return 1
			case .SUB_L:
				return 1
			case .SUB_$HL:
				return 1
			case .SUB_A:
				return 1
			case .SBC_A_B:
				return 1
			case .SBC_A_C:
				return 1
			case .SBC_A_D:
				return 1
			case .SBC_A_E:
				return 1
			case .SBC_A_H:
				return 1
			case .SBC_A_L:
				return 1
			case .SBC_A_$HL:
				return 1
			case .SBC_A_A:
				return 1
			case .AND_B:
				return 1
			case .AND_C:
				return 1
			case .AND_D:
				return 1
			case .AND_E:
				return 1
			case .AND_H:
				return 1
			case .AND_L:
				return 1
			case .AND_$HL:
				return 1
			case .AND_A:
				return 1
			case .XOR_B:
				return 1
			case .XOR_C:
				return 1
			case .XOR_D:
				return 1
			case .XOR_E:
				return 1
			case .XOR_H:
				return 1
			case .XOR_L:
				return 1
			case .XOR_$HL:
				return 1
			case .XOR_A:
				return 1
			case .OR_B:
				return 1
			case .OR_C:
				return 1
			case .OR_D:
				return 1
			case .OR_E:
				return 1
			case .OR_H:
				return 1
			case .OR_L:
				return 1
			case .OR_$HL:
				return 1
			case .OR_A:
				return 1
			case .CP_B:
				return 1
			case .CP_C:
				return 1
			case .CP_D:
				return 1
			case .CP_E:
				return 1
			case .CP_H:
				return 1
			case .CP_L:
				return 1
			case .CP_$HL:
				return 1
			case .CP_A:
				return 1
			case .RET_NZ:
				return 1
			case .POP_BC:
				return 1
			case .JP_NZ_nn:
				return 3
			case .JP_nn:
				return 3
			case .CALL_NZ_nn:
				return 3
			case .PUSH_BC:
				return 1
			case .ADD_A_n:
				return 2
			case .RST_0:
				return 1
			case .RET_Z:
				return 1
			case .RET:
				return 1
			case .JP_Z_nn:
				return 3
			case .CB(let instruction):
				return instruction.size + 1
			case .CALL_Z_nn:
				return 3
			case .CALL_nn:
				return 3
			case .ADC_A_n:
				return 2
			case .RST_8:
				return 1
			case .RET_NC:
				return 1
			case .POP_DE:
				return 1
			case .JP_NC_nn:
				return 3
			case .OUT_$n_A:
				return 2
			case .CALL_NC_nn:
				return 3
			case .PUSH_DE:
				return 1
			case .SUB_n:
				return 2
			case .RST_10:
				return 1
			case .RET_C:
				return 1
			case .EXX:
				return 1
			case .JP_C_nn:
				return 3
			case .IN_A_$n:
				return 2
			case .CALL_C_nn:
				return 3
			case .DD(let instruction):
				return instruction.size + 1
			case .SBC_A_n:
				return 2
			case .RST_18:
				return 1
			case .RET_PO:
				return 1
			case .POP_HL:
				return 1
			case .JP_PO_nn:
				return 3
			case .EX_$SP_HL:
				return 1
			case .CALL_PO_nn:
				return 3
			case .PUSH_HL:
				return 1
			case .AND_n:
				return 2
			case .RST_20:
				return 1
			case .RET_PE:
				return 1
			case .JP_$HL:
				return 1
			case .JP_PE_nn:
				return 3
			case .EX_DE_HL:
				return 1
			case .CALL_PE_nn:
				return 3
			case .ED(let instruction):
				return instruction.size + 1
			case .XOR_n:
				return 2
			case .RST_28:
				return 1
			case .RET_P:
				return 1
			case .POP_AF:
				return 1
			case .JP_P_nn:
				return 3
			case .DI:
				return 1
			case .CALL_P_nn:
				return 3
			case .PUSH_AF:
				return 1
			case .OR_n:
				return 2
			case .RST_30:
				return 1
			case .RET_M:
				return 1
			case .LD_SP_HL:
				return 1
			case .JP_M_nn:
				return 3
			case .EI:
				return 1
			case .CALL_M_nn:
				return 3
			case .FD(let instruction):
				return instruction.size + 1
			case .CP_n:
				return 2
			case .RST_38:
				return 1
			case .unknown:
				return 1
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
				self = .DJNZ_e(try unpacker.unpack(UInt8.self))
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
				self = .JR_e(try unpacker.unpack(UInt8.self))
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
				self = .JR_NZ_e(try unpacker.unpack(UInt8.self))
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
				self = .JR_Z_e(try unpacker.unpack(UInt8.self))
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
				self = .JR_NC_e(try unpacker.unpack(UInt8.self))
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
				self = .JR_C_e(try unpacker.unpack(UInt8.self))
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
				assertionFailure("Unexpected byte")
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
