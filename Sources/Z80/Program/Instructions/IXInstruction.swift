//
//  IXInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum IXInstruction {
	case ADD_IX_BC
	case ADD_IX_DE
	case LD_IX_nn(_ value: UInt16)
	case LD_$nn_IX(_ value: UInt16)
	case INC_IX
	case INC_IXH
	case DEC_IXH
	case LD_IXH_n(_ value: UInt8)
	case ADD_IX_IX
	case LD_IX_$nn(_ value: UInt16)
	case DEC_IX
	case INC_IXL
	case DEC_IXL
	case LD_IXL_n(_ value: UInt8)
	case INC_$IX_d(_ value: UInt8)
	case DEC_$IX_d(_ value: UInt8)
	case LD_$IX_d_n(_ value: UInt8)
	case ADD_IX_SP
	case LD_B_$IX_d(_ value: UInt8)
	case LD_C_$IX_d(_ value: UInt8)
	case LD_D_$IX_d(_ value: UInt8)
	case LD_E_$IX_d(_ value: UInt8)
	case LD_H_$IX_d(_ value: UInt8)
	case LD_L_$IX_d(_ value: UInt8)
	case LD_$IX_d_B(_ value: UInt8)
	case LD_$IX_d_C(_ value: UInt8)
	case LD_$IX_d_D(_ value: UInt8)
	case LD_$IX_d_E(_ value: UInt8)
	case LD_$IX_d_H(_ value: UInt8)
	case LD_$IX_d_L(_ value: UInt8)
	case LD_$IX_d_A(_ value: UInt8)
	case LD_A_$IX_d(_ value: UInt8)
	case ADD_A_$IX_d(_ value: UInt8)
	case ADC_A_$IX_d(_ value: UInt8)
	case SUB_$IX_d(_ value: UInt8)
	case SBC_A_$IX_d(_ value: UInt8)
	case AND_$IX_d(_ value: UInt8)
	case XOR_$IX_d(_ value: UInt8)
	case OR_$IX_d(_ value: UInt8)
	case CP_$IX_d(_ value: UInt8)
	case CB(_ instruction: IXBitInstruction)
	case unknown(byte: UInt8)
}

extension IXInstruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x09:
				self = .ADD_IX_BC
			case 0x19:
				self = .ADD_IX_DE
			case 0x21:
				self = .LD_IX_nn(data.read(offset))
				offset += 2
			case 0x22:
				self = .LD_$nn_IX(data.read(offset))
				offset += 2
			case 0x23:
				self = .INC_IX
			case 0x24:
				self = .INC_IXH
			case 0x25:
				self = .DEC_IXH
			case 0x26:
				self = .LD_IXH_n(data.read(offset))
				offset += 1
			case 0x29:
				self = .ADD_IX_IX
			case 0x2A:
				self = .LD_IX_$nn(data.read(offset))
				offset += 2
			case 0x2B:
				self = .DEC_IX
			case 0x2C:
				self = .INC_IXL
			case 0x2D:
				self = .DEC_IXL
			case 0x2E:
				self = .LD_IXL_n(data.read(offset))
				offset += 1
			case 0x34:
				self = .INC_$IX_d(data.read(offset))
				offset += 1
			case 0x35:
				self = .DEC_$IX_d(data.read(offset))
				offset += 1
			case 0x36:
				self = .LD_$IX_d_n(data.read(offset))
				offset += 1
			case 0x39:
				self = .ADD_IX_SP
			case 0x46:
				self = .LD_B_$IX_d(data.read(offset))
				offset += 1
			case 0x4E:
				self = .LD_C_$IX_d(data.read(offset))
				offset += 1
			case 0x56:
				self = .LD_D_$IX_d(data.read(offset))
				offset += 1
			case 0x5E:
				self = .LD_E_$IX_d(data.read(offset))
				offset += 1
			case 0x66:
				self = .LD_H_$IX_d(data.read(offset))
				offset += 1
			case 0x6E:
				self = .LD_L_$IX_d(data.read(offset))
				offset += 1
			case 0x70:
				self = .LD_$IX_d_B(data.read(offset))
				offset += 1
			case 0x71:
				self = .LD_$IX_d_C(data.read(offset))
				offset += 1
			case 0x72:
				self = .LD_$IX_d_D(data.read(offset))
				offset += 1
			case 0x73:
				self = .LD_$IX_d_E(data.read(offset))
				offset += 1
			case 0x74:
				self = .LD_$IX_d_H(data.read(offset))
				offset += 1
			case 0x75:
				self = .LD_$IX_d_L(data.read(offset))
				offset += 1
			case 0x77:
				self = .LD_$IX_d_A(data.read(offset))
				offset += 1
			case 0x7E:
				self = .LD_A_$IX_d(data.read(offset))
				offset += 1
			case 0x86:
				self = .ADD_A_$IX_d(data.read(offset))
				offset += 1
			case 0x8E:
				self = .ADC_A_$IX_d(data.read(offset))
				offset += 1
			case 0x96:
				self = .SUB_$IX_d(data.read(offset))
				offset += 1
			case 0x9E:
				self = .SBC_A_$IX_d(data.read(offset))
				offset += 1
			case 0xA6:
				self = .AND_$IX_d(data.read(offset))
				offset += 1
			case 0xAE:
				self = .XOR_$IX_d(data.read(offset))
				offset += 1
			case 0xB6:
				self = .OR_$IX_d(data.read(offset))
				offset += 1
			case 0xBE:
				self = .CP_$IX_d(data.read(offset))
				offset += 1
			case 0xCB:
				self = .CB(IXBitInstruction(from: data, offset: &offset))
			default:
				assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .ADD_IX_BC:
				return [0x09]
			case .ADD_IX_DE:
				return [0x19]
			case .LD_IX_nn(let value):
				return [0x21, value.high, value.low]
			case .LD_$nn_IX(let value):
				return [0x22, value.high, value.low]
			case .INC_IX:
				return [0x23]
			case .INC_IXH:
				return [0x24]
			case .DEC_IXH:
				return [0x25]
			case .LD_IXH_n(let value):
				return [0x26, value]
			case .ADD_IX_IX:
				return [0x29]
			case .LD_IX_$nn(let value):
				return [0x2A, value.high, value.low]
			case .DEC_IX:
				return [0x2B]
			case .INC_IXL:
				return [0x2C]
			case .DEC_IXL:
				return [0x2D]
			case .LD_IXL_n(let value):
				return [0x2E, value]
			case .INC_$IX_d(let value):
				return [0x34, value]
			case .DEC_$IX_d(let value):
				return [0x35, value]
			case .LD_$IX_d_n(let value):
				return [0x36, value]
			case .ADD_IX_SP:
				return [0x39]
			case .LD_B_$IX_d(let value):
				return [0x46, value]
			case .LD_C_$IX_d(let value):
				return [0x4E, value]
			case .LD_D_$IX_d(let value):
				return [0x56, value]
			case .LD_E_$IX_d(let value):
				return [0x5E, value]
			case .LD_H_$IX_d(let value):
				return [0x66, value]
			case .LD_L_$IX_d(let value):
				return [0x6E, value]
			case .LD_$IX_d_B(let value):
				return [0x70, value]
			case .LD_$IX_d_C(let value):
				return [0x71, value]
			case .LD_$IX_d_D(let value):
				return [0x72, value]
			case .LD_$IX_d_E(let value):
				return [0x73, value]
			case .LD_$IX_d_H(let value):
				return [0x74, value]
			case .LD_$IX_d_L(let value):
				return [0x75, value]
			case .LD_$IX_d_A(let value):
				return [0x77, value]
			case .LD_A_$IX_d(let value):
				return [0x7E, value]
			case .ADD_A_$IX_d(let value):
				return [0x86, value]
			case .ADC_A_$IX_d(let value):
				return [0x8E, value]
			case .SUB_$IX_d(let value):
				return [0x96, value]
			case .SBC_A_$IX_d(let value):
				return [0x9E, value]
			case .AND_$IX_d(let value):
				return [0xA6, value]
			case .XOR_$IX_d(let value):
				return [0xAE, value]
			case .OR_$IX_d(let value):
				return [0xB6, value]
			case .CP_$IX_d(let value):
				return [0xBE, value]
			case .CB(let instruction):
				return [0xCB] + instruction.bytes
			case .unknown(let byte):
				return [byte]
		}
	}

	public var description: String {
		switch self {
			case .ADD_IX_BC:
				return "Add BC to IX"
			case .ADD_IX_DE:
				return "Add DE to IX"
			case .LD_IX_nn:
				return "Load 16-bit immediate into IX"
			case .LD_$nn_IX:
				return "Store IX in memory at address nn"
			case .INC_IX:
				return "Increment IX"
			case .INC_IXH:
				return "Increment IXH"
			case .DEC_IXH:
				return "Decrement IXH"
			case .LD_IXH_n:
				return "Load 8-bit immediate into IXH"
			case .ADD_IX_IX:
				return "Add IX to IX"
			case .LD_IX_$nn:
				return "Load IX from memory at address nn"
			case .DEC_IX:
				return "Decrement IX"
			case .INC_IXL:
				return "Increment IXL"
			case .DEC_IXL:
				return "Decrement IXL"
			case .LD_IXL_n:
				return "Load 8-bit immediate into IXL"
			case .INC_$IX_d:
				return "Increment value at memory IX+d"
			case .DEC_$IX_d:
				return "Decrement value at memory IX+d"
			case .LD_$IX_d_n:
				return "Load 8-bit immediate into memory IX+d"
			case .ADD_IX_SP:
				return "Add SP to IX"
			case .LD_B_$IX_d:
				return "Load value at memory IX+d into B"
			case .LD_C_$IX_d:
				return "Load value at memory IX+d into C"
			case .LD_D_$IX_d:
				return "Load value at memory IX+d into D"
			case .LD_E_$IX_d:
				return "Load value at memory IX+d into E"
			case .LD_H_$IX_d:
				return "Load value at memory IX+d into H"
			case .LD_L_$IX_d:
				return "Load value at memory IX+d into L"
			case .LD_$IX_d_B:
				return "Store B in memory at address IX+d"
			case .LD_$IX_d_C:
				return "Store C in memory at address IX+d"
			case .LD_$IX_d_D:
				return "Store D in memory at address IX+d"
			case .LD_$IX_d_E:
				return "Store E in memory at address IX+d"
			case .LD_$IX_d_H:
				return "Store H in memory at address IX+d"
			case .LD_$IX_d_L:
				return "Store L in memory at address IX+d"
			case .LD_$IX_d_A:
				return "Store A in memory at address IX+d"
			case .LD_A_$IX_d:
				return "Load value at memory IX+d into A"
			case .ADD_A_$IX_d:
				return "Add value at memory IX+d to A"
			case .ADC_A_$IX_d:
				return "Add value at memory IX+d with carry to A"
			case .SUB_$IX_d:
				return "Subtract value at memory IX+d from A"
			case .SBC_A_$IX_d:
				return "Subtract value at memory IX+d with borrow from A"
			case .AND_$IX_d:
				return "Logical AND value at memory IX+d with A"
			case .XOR_$IX_d:
				return "Logical XOR value at memory IX+d with A"
			case .OR_$IX_d:
				return "Logical OR value at memory IX+d with A"
			case .CP_$IX_d:
				return "Compare value at memory IX+d with A"
			case .CB:
				return "CB prefix"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
		switch self {
			case .ADD_IX_BC:
				return "ADD IX,BC"
			case .ADD_IX_DE:
				return "ADD IX,DE"
			case .LD_IX_nn:
				return "LD IX,nn"
			case .LD_$nn_IX:
				return "LD (nn),IX"
			case .INC_IX:
				return "INC IX"
			case .INC_IXH:
				return "INC IXH"
			case .DEC_IXH:
				return "DEC IXH"
			case .LD_IXH_n:
				return "LD IXH,n"
			case .ADD_IX_IX:
				return "ADD IX,IX"
			case .LD_IX_$nn:
				return "LD IX,(nn)"
			case .DEC_IX:
				return "DEC IX"
			case .INC_IXL:
				return "INC IXL"
			case .DEC_IXL:
				return "DEC IXL"
			case .LD_IXL_n:
				return "LD IXL,n"
			case .INC_$IX_d:
				return "INC (IX+d)"
			case .DEC_$IX_d:
				return "DEC (IX+d)"
			case .LD_$IX_d_n:
				return "LD (IX+d),n"
			case .ADD_IX_SP:
				return "ADD IX,SP"
			case .LD_B_$IX_d:
				return "LD B,(IX+d)"
			case .LD_C_$IX_d:
				return "LD C,(IX+d)"
			case .LD_D_$IX_d:
				return "LD D,(IX+d)"
			case .LD_E_$IX_d:
				return "LD E,(IX+d)"
			case .LD_H_$IX_d:
				return "LD H,(IX+d)"
			case .LD_L_$IX_d:
				return "LD L,(IX+d)"
			case .LD_$IX_d_B:
				return "LD (IX+d),B"
			case .LD_$IX_d_C:
				return "LD (IX+d),C"
			case .LD_$IX_d_D:
				return "LD (IX+d),D"
			case .LD_$IX_d_E:
				return "LD (IX+d),E"
			case .LD_$IX_d_H:
				return "LD (IX+d),H"
			case .LD_$IX_d_L:
				return "LD (IX+d),L"
			case .LD_$IX_d_A:
				return "LD (IX+d),A"
			case .LD_A_$IX_d:
				return "LD A,(IX+d)"
			case .ADD_A_$IX_d:
				return "ADD A,(IX+d)"
			case .ADC_A_$IX_d:
				return "ADC A,(IX+d)"
			case .SUB_$IX_d:
				return "SUB (IX+d)"
			case .SBC_A_$IX_d:
				return "SBC A,(IX+d)"
			case .AND_$IX_d:
				return "AND (IX+d)"
			case .XOR_$IX_d:
				return "XOR (IX+d)"
			case .OR_$IX_d:
				return "OR (IX+d)"
			case .CP_$IX_d:
				return "CP (IX+d)"
			case .CB(let instruction):
				return "CB" + " " + instruction.mnemonic
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .ADD_IX_BC:
				return 1
			case .ADD_IX_DE:
				return 1
			case .LD_IX_nn:
				return 3
			case .LD_$nn_IX:
				return 3
			case .INC_IX:
				return 1
			case .INC_IXH:
				return 1
			case .DEC_IXH:
				return 1
			case .LD_IXH_n:
				return 2
			case .ADD_IX_IX:
				return 1
			case .LD_IX_$nn:
				return 3
			case .DEC_IX:
				return 1
			case .INC_IXL:
				return 1
			case .DEC_IXL:
				return 1
			case .LD_IXL_n:
				return 2
			case .INC_$IX_d:
				return 2
			case .DEC_$IX_d:
				return 2
			case .LD_$IX_d_n:
				return 2
			case .ADD_IX_SP:
				return 1
			case .LD_B_$IX_d:
				return 2
			case .LD_C_$IX_d:
				return 2
			case .LD_D_$IX_d:
				return 2
			case .LD_E_$IX_d:
				return 2
			case .LD_H_$IX_d:
				return 2
			case .LD_L_$IX_d:
				return 2
			case .LD_$IX_d_B:
				return 2
			case .LD_$IX_d_C:
				return 2
			case .LD_$IX_d_D:
				return 2
			case .LD_$IX_d_E:
				return 2
			case .LD_$IX_d_H:
				return 2
			case .LD_$IX_d_L:
				return 2
			case .LD_$IX_d_A:
				return 2
			case .LD_A_$IX_d:
				return 2
			case .ADD_A_$IX_d:
				return 2
			case .ADC_A_$IX_d:
				return 2
			case .SUB_$IX_d:
				return 2
			case .SBC_A_$IX_d:
				return 2
			case .AND_$IX_d:
				return 2
			case .XOR_$IX_d:
				return 2
			case .OR_$IX_d:
				return 2
			case .CP_$IX_d:
				return 2
			case .CB(let instruction):
				return instruction.size + 1
			case .unknown:
				return 1
		}
	}
}

extension IXInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x09:
				self = .ADD_IX_BC
			case 0x19:
				self = .ADD_IX_DE
			case 0x21:
				self = .LD_IX_nn(try unpacker.unpack(UInt16.self))
			case 0x22:
				self = .LD_$nn_IX(try unpacker.unpack(UInt16.self))
			case 0x23:
				self = .INC_IX
			case 0x24:
				self = .INC_IXH
			case 0x25:
				self = .DEC_IXH
			case 0x26:
				self = .LD_IXH_n(try unpacker.unpack(UInt8.self))
			case 0x29:
				self = .ADD_IX_IX
			case 0x2A:
				self = .LD_IX_$nn(try unpacker.unpack(UInt16.self))
			case 0x2B:
				self = .DEC_IX
			case 0x2C:
				self = .INC_IXL
			case 0x2D:
				self = .DEC_IXL
			case 0x2E:
				self = .LD_IXL_n(try unpacker.unpack(UInt8.self))
			case 0x34:
				self = .INC_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x35:
				self = .DEC_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x36:
				self = .LD_$IX_d_n(try unpacker.unpack(UInt8.self))
			case 0x39:
				self = .ADD_IX_SP
			case 0x46:
				self = .LD_B_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x4E:
				self = .LD_C_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x56:
				self = .LD_D_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x5E:
				self = .LD_E_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x66:
				self = .LD_H_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x6E:
				self = .LD_L_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x70:
				self = .LD_$IX_d_B(try unpacker.unpack(UInt8.self))
			case 0x71:
				self = .LD_$IX_d_C(try unpacker.unpack(UInt8.self))
			case 0x72:
				self = .LD_$IX_d_D(try unpacker.unpack(UInt8.self))
			case 0x73:
				self = .LD_$IX_d_E(try unpacker.unpack(UInt8.self))
			case 0x74:
				self = .LD_$IX_d_H(try unpacker.unpack(UInt8.self))
			case 0x75:
				self = .LD_$IX_d_L(try unpacker.unpack(UInt8.self))
			case 0x77:
				self = .LD_$IX_d_A(try unpacker.unpack(UInt8.self))
			case 0x7E:
				self = .LD_A_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x86:
				self = .ADD_A_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x8E:
				self = .ADC_A_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x96:
				self = .SUB_$IX_d(try unpacker.unpack(UInt8.self))
			case 0x9E:
				self = .SBC_A_$IX_d(try unpacker.unpack(UInt8.self))
			case 0xA6:
				self = .AND_$IX_d(try unpacker.unpack(UInt8.self))
			case 0xAE:
				self = .XOR_$IX_d(try unpacker.unpack(UInt8.self))
			case 0xB6:
				self = .OR_$IX_d(try unpacker.unpack(UInt8.self))
			case 0xBE:
				self = .CP_$IX_d(try unpacker.unpack(UInt8.self))
			case 0xCB:
				self = .CB(try IXBitInstruction(from: &unpacker))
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

extension IXInstruction: Sendable {

}
