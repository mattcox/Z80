//
//  BitInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum BitInstruction {
	case RLC_B
	case RLC_C
	case RLC_D
	case RLC_E
	case RLC_H
	case RLC_L
	case RLC_$HL
	case RLC_A
	case RRC_B
	case RRC_C
	case RRC_D
	case RRC_E
	case RRC_H
	case RRC_L
	case RRC_$HL
	case RRC_A
	case RL_B
	case RL_C
	case RL_D
	case RL_E
	case RL_H
	case RL_L
	case RL_$HL
	case RL_A
	case RR_B
	case RR_C
	case RR_D
	case RR_E
	case RR_H
	case RR_L
	case RR_$HL
	case RR_A
	case SLA_B
	case SLA_C
	case SLA_D
	case SLA_E
	case SLA_H
	case SLA_L
	case SLA_$HL
	case SLA_A
	case SRA_B
	case SRA_C
	case SRA_D
	case SRA_E
	case SRA_H
	case SRA_L
	case SRA_$HL
	case SRA_A
	case SWAP_B
	case SWAP_C
	case SWAP_D
	case SWAP_E
	case SWAP_H
	case SWAP_L
	case SWAP_$HL
	case SWAP_A
	case SRL_B
	case SRL_C
	case SRL_D
	case SRL_E
	case SRL_H
	case SRL_L
	case SRL_$HL
	case SRL_A
	case BIT_0_B
	case BIT_0_C
	case BIT_0_D
	case BIT_0_E
	case BIT_0_H
	case BIT_0_L
	case BIT_0_$HL
	case BIT_0_A
	case BIT_1_B
	case BIT_1_C
	case BIT_1_D
	case BIT_1_E
	case BIT_1_H
	case BIT_1_L
	case BIT_1_$HL
	case BIT_1_A
	case BIT_2_B
	case BIT_2_C
	case BIT_2_D
	case BIT_2_E
	case BIT_2_H
	case BIT_2_L
	case BIT_2_$HL
	case BIT_2_A
	case BIT_3_B
	case BIT_3_C
	case BIT_3_D
	case BIT_3_E
	case BIT_3_H
	case BIT_3_L
	case BIT_3_$HL
	case BIT_3_A
	case BIT_4_B
	case BIT_4_C
	case BIT_4_D
	case BIT_4_E
	case BIT_4_H
	case BIT_4_L
	case BIT_4_$HL
	case BIT_4_A
	case BIT_5_B
	case BIT_5_C
	case BIT_5_D
	case BIT_5_E
	case BIT_5_H
	case BIT_5_L
	case BIT_5_$HL
	case BIT_5_A
	case BIT_6_B
	case BIT_6_C
	case BIT_6_D
	case BIT_6_E
	case BIT_6_H
	case BIT_6_L
	case BIT_6_$HL
	case BIT_6_A
	case BIT_7_B
	case BIT_7_C
	case BIT_7_D
	case BIT_7_E
	case BIT_7_H
	case BIT_7_L
	case BIT_7_$HL
	case BIT_7_A
	case RES_0_B
	case RES_0_C
	case RES_0_D
	case RES_0_E
	case RES_0_H
	case RES_0_L
	case RES_0_$HL
	case RES_0_A
	case RES_1_B
	case RES_1_C
	case RES_1_D
	case RES_1_E
	case RES_1_H
	case RES_1_L
	case RES_1_$HL
	case RES_1_A
	case RES_2_B
	case RES_2_C
	case RES_2_D
	case RES_2_E
	case RES_2_H
	case RES_2_L
	case RES_2_$HL
	case RES_2_A
	case RES_3_B
	case RES_3_C
	case RES_3_D
	case RES_3_E
	case RES_3_H
	case RES_3_L
	case RES_3_$HL
	case RES_3_A
	case RES_4_B
	case RES_4_C
	case RES_4_D
	case RES_4_E
	case RES_4_H
	case RES_4_L
	case RES_4_$HL
	case RES_4_A
	case RES_5_B
	case RES_5_C
	case RES_5_D
	case RES_5_E
	case RES_5_H
	case RES_5_L
	case RES_5_$HL
	case RES_5_A
	case RES_6_B
	case RES_6_C
	case RES_6_D
	case RES_6_E
	case RES_6_H
	case RES_6_L
	case RES_6_$HL
	case RES_6_A
	case RES_7_B
	case RES_7_C
	case RES_7_D
	case RES_7_E
	case RES_7_H
	case RES_7_L
	case RES_7_$HL
	case RES_7_A
	case SET_0_B
	case SET_0_C
	case SET_0_D
	case SET_0_E
	case SET_0_H
	case SET_0_L
	case SET_0_$HL
	case SET_0_A
	case SET_1_B
	case SET_1_C
	case SET_1_D
	case SET_1_E
	case SET_1_H
	case SET_1_L
	case SET_1_$HL
	case SET_1_A
	case SET_2_B
	case SET_2_C
	case SET_2_D
	case SET_2_E
	case SET_2_H
	case SET_2_L
	case SET_2_$HL
	case SET_2_A
	case SET_3_B
	case SET_3_C
	case SET_3_D
	case SET_3_E
	case SET_3_H
	case SET_3_L
	case SET_3_$HL
	case SET_3_A
	case SET_4_B
	case SET_4_C
	case SET_4_D
	case SET_4_E
	case SET_4_H
	case SET_4_L
	case SET_4_$HL
	case SET_4_A
	case SET_5_B
	case SET_5_C
	case SET_5_D
	case SET_5_E
	case SET_5_H
	case SET_5_L
	case SET_5_$HL
	case SET_5_A
	case SET_6_B
	case SET_6_C
	case SET_6_D
	case SET_6_E
	case SET_6_H
	case SET_6_L
	case SET_6_$HL
	case SET_6_A
	case SET_7_B
	case SET_7_C
	case SET_7_D
	case SET_7_E
	case SET_7_H
	case SET_7_L
	case SET_7_$HL
	case SET_7_A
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
				assertionFailure("Unexpected byte")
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

	public var description: String {
		switch self {
			case .RLC_B:
				return "Rotate B left"
			case .RLC_C:
				return "Rotate C left"
			case .RLC_D:
				return "Rotate D left"
			case .RLC_E:
				return "Rotate E left"
			case .RLC_H:
				return "Rotate H left"
			case .RLC_L:
				return "Rotate L left"
			case .RLC_$HL:
				return "Rotate value at memory HL left"
			case .RLC_A:
				return "Rotate A left"
			case .RRC_B:
				return "Rotate B right"
			case .RRC_C:
				return "Rotate C right"
			case .RRC_D:
				return "Rotate D right"
			case .RRC_E:
				return "Rotate E right"
			case .RRC_H:
				return "Rotate H right"
			case .RRC_L:
				return "Rotate L right"
			case .RRC_$HL:
				return "Rotate value at memory HL right"
			case .RRC_A:
				return "Rotate A right"
			case .RL_B:
				return "Rotate B left through carry"
			case .RL_C:
				return "Rotate C left through carry"
			case .RL_D:
				return "Rotate D left through carry"
			case .RL_E:
				return "Rotate E left through carry"
			case .RL_H:
				return "Rotate H left through carry"
			case .RL_L:
				return "Rotate L left through carry"
			case .RL_$HL:
				return "Rotate value at memory HL left through carry"
			case .RL_A:
				return "Rotate A left through carry"
			case .RR_B:
				return "Rotate B right through carry"
			case .RR_C:
				return "Rotate C right through carry"
			case .RR_D:
				return "Rotate D right through carry"
			case .RR_E:
				return "Rotate E right through carry"
			case .RR_H:
				return "Rotate H right through carry"
			case .RR_L:
				return "Rotate L right through carry"
			case .RR_$HL:
				return "Rotate value at memory HL right through carry"
			case .RR_A:
				return "Rotate A right through carry"
			case .SLA_B:
				return "Shift B left arithmetic"
			case .SLA_C:
				return "Shift C left arithmetic"
			case .SLA_D:
				return "Shift D left arithmetic"
			case .SLA_E:
				return "Shift E left arithmetic"
			case .SLA_H:
				return "Shift H left arithmetic"
			case .SLA_L:
				return "Shift L left arithmetic"
			case .SLA_$HL:
				return "Shift value at memory HL left arithmetic"
			case .SLA_A:
				return "Shift A left arithmetic"
			case .SRA_B:
				return "Shift B right arithmetic"
			case .SRA_C:
				return "Shift C right arithmetic"
			case .SRA_D:
				return "Shift D right arithmetic"
			case .SRA_E:
				return "Shift E right arithmetic"
			case .SRA_H:
				return "Shift H right arithmetic"
			case .SRA_L:
				return "Shift L right arithmetic"
			case .SRA_$HL:
				return "Shift value at memory HL right arithmetic"
			case .SRA_A:
				return "Shift A right arithmetic"
			case .SWAP_B:
				return "Shift B left logical"
			case .SWAP_C:
				return "Shift C left logical"
			case .SWAP_D:
				return "Shift D left logical"
			case .SWAP_E:
				return "Shift E left logical"
			case .SWAP_H:
				return "Shift H left logical"
			case .SWAP_L:
				return "Shift L left logical"
			case .SWAP_$HL:
				return "Shift value at memory HL left logical"
			case .SWAP_A:
				return "Shift A left logical"
			case .SRL_B:
				return "Shift B right logical"
			case .SRL_C:
				return "Shift C right logical"
			case .SRL_D:
				return "Shift D right logical"
			case .SRL_E:
				return "Shift E right logical"
			case .SRL_H:
				return "Shift H right logical"
			case .SRL_L:
				return "Shift L right logical"
			case .SRL_$HL:
				return "Shift value at memory HL right logical"
			case .SRL_A:
				return "Shift A right logical"
			case .BIT_0_B:
				return "Test bit 0 of B"
			case .BIT_0_C:
				return "Test bit 0 of C"
			case .BIT_0_D:
				return "Test bit 0 of D"
			case .BIT_0_E:
				return "Test bit 0 of E"
			case .BIT_0_H:
				return "Test bit 0 of H"
			case .BIT_0_L:
				return "Test bit 0 of L"
			case .BIT_0_$HL:
				return "Test bit 0 of value at memory HL"
			case .BIT_0_A:
				return "Test bit 0 of A"
			case .BIT_1_B:
				return "Test bit 1 of B"
			case .BIT_1_C:
				return "Test bit 1 of C"
			case .BIT_1_D:
				return "Test bit 1 of D"
			case .BIT_1_E:
				return "Test bit 1 of E"
			case .BIT_1_H:
				return "Test bit 1 of H"
			case .BIT_1_L:
				return "Test bit 1 of L"
			case .BIT_1_$HL:
				return "Test bit 1 of value at memory HL"
			case .BIT_1_A:
				return "Test bit 1 of A"
			case .BIT_2_B:
				return "Test bit 2 of B"
			case .BIT_2_C:
				return "Test bit 2 of C"
			case .BIT_2_D:
				return "Test bit 2 of D"
			case .BIT_2_E:
				return "Test bit 2 of E"
			case .BIT_2_H:
				return "Test bit 2 of H"
			case .BIT_2_L:
				return "Test bit 2 of L"
			case .BIT_2_$HL:
				return "Test bit 2 of value at memory HL"
			case .BIT_2_A:
				return "Test bit 2 of A"
			case .BIT_3_B:
				return "Test bit 3 of B"
			case .BIT_3_C:
				return "Test bit 3 of C"
			case .BIT_3_D:
				return "Test bit 3 of D"
			case .BIT_3_E:
				return "Test bit 3 of E"
			case .BIT_3_H:
				return "Test bit 3 of H"
			case .BIT_3_L:
				return "Test bit 3 of L"
			case .BIT_3_$HL:
				return "Test bit 3 of value at memory HL"
			case .BIT_3_A:
				return "Test bit 3 of A"
			case .BIT_4_B:
				return "Test bit 4 of B"
			case .BIT_4_C:
				return "Test bit 4 of C"
			case .BIT_4_D:
				return "Test bit 4 of D"
			case .BIT_4_E:
				return "Test bit 4 of E"
			case .BIT_4_H:
				return "Test bit 4 of H"
			case .BIT_4_L:
				return "Test bit 4 of L"
			case .BIT_4_$HL:
				return "Test bit 4 of value at memory HL"
			case .BIT_4_A:
				return "Test bit 4 of A"
			case .BIT_5_B:
				return "Test bit 5 of B"
			case .BIT_5_C:
				return "Test bit 5 of C"
			case .BIT_5_D:
				return "Test bit 5 of D"
			case .BIT_5_E:
				return "Test bit 5 of E"
			case .BIT_5_H:
				return "Test bit 5 of H"
			case .BIT_5_L:
				return "Test bit 5 of L"
			case .BIT_5_$HL:
				return "Test bit 5 of value at memory HL"
			case .BIT_5_A:
				return "Test bit 5 of A"
			case .BIT_6_B:
				return "Test bit 6 of B"
			case .BIT_6_C:
				return "Test bit 6 of C"
			case .BIT_6_D:
				return "Test bit 6 of D"
			case .BIT_6_E:
				return "Test bit 6 of E"
			case .BIT_6_H:
				return "Test bit 6 of H"
			case .BIT_6_L:
				return "Test bit 6 of L"
			case .BIT_6_$HL:
				return "Test bit 6 of value at memory HL"
			case .BIT_6_A:
				return "Test bit 6 of A"
			case .BIT_7_B:
				return "Test bit 7 of B"
			case .BIT_7_C:
				return "Test bit 7 of C"
			case .BIT_7_D:
				return "Test bit 7 of D"
			case .BIT_7_E:
				return "Test bit 7 of E"
			case .BIT_7_H:
				return "Test bit 7 of H"
			case .BIT_7_L:
				return "Test bit 7 of L"
			case .BIT_7_$HL:
				return "Test bit 7 of value at memory HL"
			case .BIT_7_A:
				return "Test bit 7 of A"
			case .RES_0_B:
				return "Reset bit 0 of B"
			case .RES_0_C:
				return "Reset bit 0 of C"
			case .RES_0_D:
				return "Reset bit 0 of D"
			case .RES_0_E:
				return "Reset bit 0 of E"
			case .RES_0_H:
				return "Reset bit 0 of H"
			case .RES_0_L:
				return "Reset bit 0 of L"
			case .RES_0_$HL:
				return "Reset bit 0 of value at memory HL"
			case .RES_0_A:
				return "Reset bit 0 of A"
			case .RES_1_B:
				return "Reset bit 1 of B"
			case .RES_1_C:
				return "Reset bit 1 of C"
			case .RES_1_D:
				return "Reset bit 1 of D"
			case .RES_1_E:
				return "Reset bit 1 of E"
			case .RES_1_H:
				return "Reset bit 1 of H"
			case .RES_1_L:
				return "Reset bit 1 of L"
			case .RES_1_$HL:
				return "Reset bit 1 of value at memory HL"
			case .RES_1_A:
				return "Reset bit 1 of A"
			case .RES_2_B:
				return "Reset bit 2 of B"
			case .RES_2_C:
				return "Reset bit 2 of C"
			case .RES_2_D:
				return "Reset bit 2 of D"
			case .RES_2_E:
				return "Reset bit 2 of E"
			case .RES_2_H:
				return "Reset bit 2 of H"
			case .RES_2_L:
				return "Reset bit 2 of L"
			case .RES_2_$HL:
				return "Reset bit 2 of value at memory HL"
			case .RES_2_A:
				return "Reset bit 2 of A"
			case .RES_3_B:
				return "Reset bit 3 of B"
			case .RES_3_C:
				return "Reset bit 3 of C"
			case .RES_3_D:
				return "Reset bit 3 of D"
			case .RES_3_E:
				return "Reset bit 3 of E"
			case .RES_3_H:
				return "Reset bit 3 of H"
			case .RES_3_L:
				return "Reset bit 3 of L"
			case .RES_3_$HL:
				return "Reset bit 3 of value at memory HL"
			case .RES_3_A:
				return "Reset bit 3 of A"
			case .RES_4_B:
				return "Reset bit 4 of B"
			case .RES_4_C:
				return "Reset bit 4 of C"
			case .RES_4_D:
				return "Reset bit 4 of D"
			case .RES_4_E:
				return "Reset bit 4 of E"
			case .RES_4_H:
				return "Reset bit 4 of H"
			case .RES_4_L:
				return "Reset bit 4 of L"
			case .RES_4_$HL:
				return "Reset bit 4 of value at memory HL"
			case .RES_4_A:
				return "Reset bit 4 of A"
			case .RES_5_B:
				return "Reset bit 5 of B"
			case .RES_5_C:
				return "Reset bit 5 of C"
			case .RES_5_D:
				return "Reset bit 5 of D"
			case .RES_5_E:
				return "Reset bit 5 of E"
			case .RES_5_H:
				return "Reset bit 5 of H"
			case .RES_5_L:
				return "Reset bit 5 of L"
			case .RES_5_$HL:
				return "Reset bit 5 of value at memory HL"
			case .RES_5_A:
				return "Reset bit 5 of A"
			case .RES_6_B:
				return "Reset bit 6 of B"
			case .RES_6_C:
				return "Reset bit 6 of C"
			case .RES_6_D:
				return "Reset bit 6 of D"
			case .RES_6_E:
				return "Reset bit 6 of E"
			case .RES_6_H:
				return "Reset bit 6 of H"
			case .RES_6_L:
				return "Reset bit 6 of L"
			case .RES_6_$HL:
				return "Reset bit 6 of value at memory HL"
			case .RES_6_A:
				return "Reset bit 6 of A"
			case .RES_7_B:
				return "Reset bit 7 of B"
			case .RES_7_C:
				return "Reset bit 7 of C"
			case .RES_7_D:
				return "Reset bit 7 of D"
			case .RES_7_E:
				return "Reset bit 7 of E"
			case .RES_7_H:
				return "Reset bit 7 of H"
			case .RES_7_L:
				return "Reset bit 7 of L"
			case .RES_7_$HL:
				return "Reset bit 7 of value at memory HL"
			case .RES_7_A:
				return "Reset bit 7 of A"
			case .SET_0_B:
				return "Set bit 0 of B"
			case .SET_0_C:
				return "Set bit 0 of C"
			case .SET_0_D:
				return "Set bit 0 of D"
			case .SET_0_E:
				return "Set bit 0 of E"
			case .SET_0_H:
				return "Set bit 0 of H"
			case .SET_0_L:
				return "Set bit 0 of L"
			case .SET_0_$HL:
				return "Set bit 0 of value at memory HL"
			case .SET_0_A:
				return "Set bit 0 of A"
			case .SET_1_B:
				return "Set bit 1 of B"
			case .SET_1_C:
				return "Set bit 1 of C"
			case .SET_1_D:
				return "Set bit 1 of D"
			case .SET_1_E:
				return "Set bit 1 of E"
			case .SET_1_H:
				return "Set bit 1 of H"
			case .SET_1_L:
				return "Set bit 1 of L"
			case .SET_1_$HL:
				return "Set bit 1 of value at memory HL"
			case .SET_1_A:
				return "Set bit 1 of A"
			case .SET_2_B:
				return "Set bit 2 of B"
			case .SET_2_C:
				return "Set bit 2 of C"
			case .SET_2_D:
				return "Set bit 2 of D"
			case .SET_2_E:
				return "Set bit 2 of E"
			case .SET_2_H:
				return "Set bit 2 of H"
			case .SET_2_L:
				return "Set bit 2 of L"
			case .SET_2_$HL:
				return "Set bit 2 of value at memory HL"
			case .SET_2_A:
				return "Set bit 2 of A"
			case .SET_3_B:
				return "Set bit 3 of B"
			case .SET_3_C:
				return "Set bit 3 of C"
			case .SET_3_D:
				return "Set bit 3 of D"
			case .SET_3_E:
				return "Set bit 3 of E"
			case .SET_3_H:
				return "Set bit 3 of H"
			case .SET_3_L:
				return "Set bit 3 of L"
			case .SET_3_$HL:
				return "Set bit 3 of value at memory HL"
			case .SET_3_A:
				return "Set bit 3 of A"
			case .SET_4_B:
				return "Set bit 4 of B"
			case .SET_4_C:
				return "Set bit 4 of C"
			case .SET_4_D:
				return "Set bit 4 of D"
			case .SET_4_E:
				return "Set bit 4 of E"
			case .SET_4_H:
				return "Set bit 4 of H"
			case .SET_4_L:
				return "Set bit 4 of L"
			case .SET_4_$HL:
				return "Set bit 4 of value at memory HL"
			case .SET_4_A:
				return "Set bit 4 of A"
			case .SET_5_B:
				return "Set bit 5 of B"
			case .SET_5_C:
				return "Set bit 5 of C"
			case .SET_5_D:
				return "Set bit 5 of D"
			case .SET_5_E:
				return "Set bit 5 of E"
			case .SET_5_H:
				return "Set bit 5 of H"
			case .SET_5_L:
				return "Set bit 5 of L"
			case .SET_5_$HL:
				return "Set bit 5 of value at memory HL"
			case .SET_5_A:
				return "Set bit 5 of A"
			case .SET_6_B:
				return "Set bit 6 of B"
			case .SET_6_C:
				return "Set bit 6 of C"
			case .SET_6_D:
				return "Set bit 6 of D"
			case .SET_6_E:
				return "Set bit 6 of E"
			case .SET_6_H:
				return "Set bit 6 of H"
			case .SET_6_L:
				return "Set bit 6 of L"
			case .SET_6_$HL:
				return "Set bit 6 of value at memory HL"
			case .SET_6_A:
				return "Set bit 6 of A"
			case .SET_7_B:
				return "Set bit 7 of B"
			case .SET_7_C:
				return "Set bit 7 of C"
			case .SET_7_D:
				return "Set bit 7 of D"
			case .SET_7_E:
				return "Set bit 7 of E"
			case .SET_7_H:
				return "Set bit 7 of H"
			case .SET_7_L:
				return "Set bit 7 of L"
			case .SET_7_$HL:
				return "Set bit 7 of value at memory HL"
			case .SET_7_A:
				return "Set bit 7 of A"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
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
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .RLC_B:
				return 1
			case .RLC_C:
				return 1
			case .RLC_D:
				return 1
			case .RLC_E:
				return 1
			case .RLC_H:
				return 1
			case .RLC_L:
				return 1
			case .RLC_$HL:
				return 1
			case .RLC_A:
				return 1
			case .RRC_B:
				return 1
			case .RRC_C:
				return 1
			case .RRC_D:
				return 1
			case .RRC_E:
				return 1
			case .RRC_H:
				return 1
			case .RRC_L:
				return 1
			case .RRC_$HL:
				return 1
			case .RRC_A:
				return 1
			case .RL_B:
				return 1
			case .RL_C:
				return 1
			case .RL_D:
				return 1
			case .RL_E:
				return 1
			case .RL_H:
				return 1
			case .RL_L:
				return 1
			case .RL_$HL:
				return 1
			case .RL_A:
				return 1
			case .RR_B:
				return 1
			case .RR_C:
				return 1
			case .RR_D:
				return 1
			case .RR_E:
				return 1
			case .RR_H:
				return 1
			case .RR_L:
				return 1
			case .RR_$HL:
				return 1
			case .RR_A:
				return 1
			case .SLA_B:
				return 1
			case .SLA_C:
				return 1
			case .SLA_D:
				return 1
			case .SLA_E:
				return 1
			case .SLA_H:
				return 1
			case .SLA_L:
				return 1
			case .SLA_$HL:
				return 1
			case .SLA_A:
				return 1
			case .SRA_B:
				return 1
			case .SRA_C:
				return 1
			case .SRA_D:
				return 1
			case .SRA_E:
				return 1
			case .SRA_H:
				return 1
			case .SRA_L:
				return 1
			case .SRA_$HL:
				return 1
			case .SRA_A:
				return 1
			case .SWAP_B:
				return 1
			case .SWAP_C:
				return 1
			case .SWAP_D:
				return 1
			case .SWAP_E:
				return 1
			case .SWAP_H:
				return 1
			case .SWAP_L:
				return 1
			case .SWAP_$HL:
				return 1
			case .SWAP_A:
				return 1
			case .SRL_B:
				return 1
			case .SRL_C:
				return 1
			case .SRL_D:
				return 1
			case .SRL_E:
				return 1
			case .SRL_H:
				return 1
			case .SRL_L:
				return 1
			case .SRL_$HL:
				return 1
			case .SRL_A:
				return 1
			case .BIT_0_B:
				return 1
			case .BIT_0_C:
				return 1
			case .BIT_0_D:
				return 1
			case .BIT_0_E:
				return 1
			case .BIT_0_H:
				return 1
			case .BIT_0_L:
				return 1
			case .BIT_0_$HL:
				return 1
			case .BIT_0_A:
				return 1
			case .BIT_1_B:
				return 1
			case .BIT_1_C:
				return 1
			case .BIT_1_D:
				return 1
			case .BIT_1_E:
				return 1
			case .BIT_1_H:
				return 1
			case .BIT_1_L:
				return 1
			case .BIT_1_$HL:
				return 1
			case .BIT_1_A:
				return 1
			case .BIT_2_B:
				return 1
			case .BIT_2_C:
				return 1
			case .BIT_2_D:
				return 1
			case .BIT_2_E:
				return 1
			case .BIT_2_H:
				return 1
			case .BIT_2_L:
				return 1
			case .BIT_2_$HL:
				return 1
			case .BIT_2_A:
				return 1
			case .BIT_3_B:
				return 1
			case .BIT_3_C:
				return 1
			case .BIT_3_D:
				return 1
			case .BIT_3_E:
				return 1
			case .BIT_3_H:
				return 1
			case .BIT_3_L:
				return 1
			case .BIT_3_$HL:
				return 1
			case .BIT_3_A:
				return 1
			case .BIT_4_B:
				return 1
			case .BIT_4_C:
				return 1
			case .BIT_4_D:
				return 1
			case .BIT_4_E:
				return 1
			case .BIT_4_H:
				return 1
			case .BIT_4_L:
				return 1
			case .BIT_4_$HL:
				return 1
			case .BIT_4_A:
				return 1
			case .BIT_5_B:
				return 1
			case .BIT_5_C:
				return 1
			case .BIT_5_D:
				return 1
			case .BIT_5_E:
				return 1
			case .BIT_5_H:
				return 1
			case .BIT_5_L:
				return 1
			case .BIT_5_$HL:
				return 1
			case .BIT_5_A:
				return 1
			case .BIT_6_B:
				return 1
			case .BIT_6_C:
				return 1
			case .BIT_6_D:
				return 1
			case .BIT_6_E:
				return 1
			case .BIT_6_H:
				return 1
			case .BIT_6_L:
				return 1
			case .BIT_6_$HL:
				return 1
			case .BIT_6_A:
				return 1
			case .BIT_7_B:
				return 1
			case .BIT_7_C:
				return 1
			case .BIT_7_D:
				return 1
			case .BIT_7_E:
				return 1
			case .BIT_7_H:
				return 1
			case .BIT_7_L:
				return 1
			case .BIT_7_$HL:
				return 1
			case .BIT_7_A:
				return 1
			case .RES_0_B:
				return 1
			case .RES_0_C:
				return 1
			case .RES_0_D:
				return 1
			case .RES_0_E:
				return 1
			case .RES_0_H:
				return 1
			case .RES_0_L:
				return 1
			case .RES_0_$HL:
				return 1
			case .RES_0_A:
				return 1
			case .RES_1_B:
				return 1
			case .RES_1_C:
				return 1
			case .RES_1_D:
				return 1
			case .RES_1_E:
				return 1
			case .RES_1_H:
				return 1
			case .RES_1_L:
				return 1
			case .RES_1_$HL:
				return 1
			case .RES_1_A:
				return 1
			case .RES_2_B:
				return 1
			case .RES_2_C:
				return 1
			case .RES_2_D:
				return 1
			case .RES_2_E:
				return 1
			case .RES_2_H:
				return 1
			case .RES_2_L:
				return 1
			case .RES_2_$HL:
				return 1
			case .RES_2_A:
				return 1
			case .RES_3_B:
				return 1
			case .RES_3_C:
				return 1
			case .RES_3_D:
				return 1
			case .RES_3_E:
				return 1
			case .RES_3_H:
				return 1
			case .RES_3_L:
				return 1
			case .RES_3_$HL:
				return 1
			case .RES_3_A:
				return 1
			case .RES_4_B:
				return 1
			case .RES_4_C:
				return 1
			case .RES_4_D:
				return 1
			case .RES_4_E:
				return 1
			case .RES_4_H:
				return 1
			case .RES_4_L:
				return 1
			case .RES_4_$HL:
				return 1
			case .RES_4_A:
				return 1
			case .RES_5_B:
				return 1
			case .RES_5_C:
				return 1
			case .RES_5_D:
				return 1
			case .RES_5_E:
				return 1
			case .RES_5_H:
				return 1
			case .RES_5_L:
				return 1
			case .RES_5_$HL:
				return 1
			case .RES_5_A:
				return 1
			case .RES_6_B:
				return 1
			case .RES_6_C:
				return 1
			case .RES_6_D:
				return 1
			case .RES_6_E:
				return 1
			case .RES_6_H:
				return 1
			case .RES_6_L:
				return 1
			case .RES_6_$HL:
				return 1
			case .RES_6_A:
				return 1
			case .RES_7_B:
				return 1
			case .RES_7_C:
				return 1
			case .RES_7_D:
				return 1
			case .RES_7_E:
				return 1
			case .RES_7_H:
				return 1
			case .RES_7_L:
				return 1
			case .RES_7_$HL:
				return 1
			case .RES_7_A:
				return 1
			case .SET_0_B:
				return 1
			case .SET_0_C:
				return 1
			case .SET_0_D:
				return 1
			case .SET_0_E:
				return 1
			case .SET_0_H:
				return 1
			case .SET_0_L:
				return 1
			case .SET_0_$HL:
				return 1
			case .SET_0_A:
				return 1
			case .SET_1_B:
				return 1
			case .SET_1_C:
				return 1
			case .SET_1_D:
				return 1
			case .SET_1_E:
				return 1
			case .SET_1_H:
				return 1
			case .SET_1_L:
				return 1
			case .SET_1_$HL:
				return 1
			case .SET_1_A:
				return 1
			case .SET_2_B:
				return 1
			case .SET_2_C:
				return 1
			case .SET_2_D:
				return 1
			case .SET_2_E:
				return 1
			case .SET_2_H:
				return 1
			case .SET_2_L:
				return 1
			case .SET_2_$HL:
				return 1
			case .SET_2_A:
				return 1
			case .SET_3_B:
				return 1
			case .SET_3_C:
				return 1
			case .SET_3_D:
				return 1
			case .SET_3_E:
				return 1
			case .SET_3_H:
				return 1
			case .SET_3_L:
				return 1
			case .SET_3_$HL:
				return 1
			case .SET_3_A:
				return 1
			case .SET_4_B:
				return 1
			case .SET_4_C:
				return 1
			case .SET_4_D:
				return 1
			case .SET_4_E:
				return 1
			case .SET_4_H:
				return 1
			case .SET_4_L:
				return 1
			case .SET_4_$HL:
				return 1
			case .SET_4_A:
				return 1
			case .SET_5_B:
				return 1
			case .SET_5_C:
				return 1
			case .SET_5_D:
				return 1
			case .SET_5_E:
				return 1
			case .SET_5_H:
				return 1
			case .SET_5_L:
				return 1
			case .SET_5_$HL:
				return 1
			case .SET_5_A:
				return 1
			case .SET_6_B:
				return 1
			case .SET_6_C:
				return 1
			case .SET_6_D:
				return 1
			case .SET_6_E:
				return 1
			case .SET_6_H:
				return 1
			case .SET_6_L:
				return 1
			case .SET_6_$HL:
				return 1
			case .SET_6_A:
				return 1
			case .SET_7_B:
				return 1
			case .SET_7_C:
				return 1
			case .SET_7_D:
				return 1
			case .SET_7_E:
				return 1
			case .SET_7_H:
				return 1
			case .SET_7_L:
				return 1
			case .SET_7_$HL:
				return 1
			case .SET_7_A:
				return 1
			case .unknown:
				return 1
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

extension BitInstruction: Sendable {

}
