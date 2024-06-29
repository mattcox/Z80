//
//  IYInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum IYInstruction {
	case ADD_IY_BC
	case ADD_IY_DE
	case LD_IY_nn(_ value: UInt16)
	case LD_$nn_IY(_ value: UInt16)
	case INC_IY
	case INC_IYH
	case DEC_IYH
	case LD_IYH_n(_ value: UInt8)
	case ADD_IY_IY
	case LD_IY_$nn(_ value: UInt16)
	case DEC_IY
	case INC_IYL
	case DEC_IYL
	case LD_IYL_n(_ value: UInt8)
	case INC_$IY_d(_ value: UInt8)
	case DEC_$IY_d(_ value: UInt8)
	case LD_$IY_d_n(_ value: UInt8)
	case ADD_IY_SP
	case LD_B_$IY_d(_ value: UInt8)
	case LD_C_$IY_d(_ value: UInt8)
	case LD_D_$IY_d(_ value: UInt8)
	case LD_E_$IY_d(_ value: UInt8)
	case LD_H_$IY_d(_ value: UInt8)
	case LD_L_$IY_d(_ value: UInt8)
	case LD_$IY_d_B(_ value: UInt8)
	case LD_$IY_d_C(_ value: UInt8)
	case LD_$IY_d_D(_ value: UInt8)
	case LD_$IY_d_E(_ value: UInt8)
	case LD_$IY_d_H(_ value: UInt8)
	case LD_$IY_d_L(_ value: UInt8)
	case LD_$IY_d_A(_ value: UInt8)
	case LD_A_$IY_d(_ value: UInt8)
	case ADD_A_$IY_d(_ value: UInt8)
	case ADC_A_$IY_d(_ value: UInt8)
	case SUB_$IY_d(_ value: UInt8)
	case SBC_A_$IY_d(_ value: UInt8)
	case AND_$IY_d(_ value: UInt8)
	case XOR_$IY_d(_ value: UInt8)
	case OR_$IY_d(_ value: UInt8)
	case CP_$IY_d(_ value: UInt8)
	case CB(_ instruction: IYBitInstruction)
	case unknown(byte: UInt8)
}

extension IYInstruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x09:
				self = .ADD_IY_BC
			case 0x19:
				self = .ADD_IY_DE
			case 0x21:
				self = .LD_IY_nn(data.read(offset))
				offset += 2
			case 0x22:
				self = .LD_$nn_IY(data.read(offset))
				offset += 2
			case 0x23:
				self = .INC_IY
			case 0x24:
				self = .INC_IYH
			case 0x25:
				self = .DEC_IYH
			case 0x26:
				self = .LD_IYH_n(data.read(offset))
				offset += 1
			case 0x29:
				self = .ADD_IY_IY
			case 0x2A:
				self = .LD_IY_$nn(data.read(offset))
				offset += 2
			case 0x2B:
				self = .DEC_IY
			case 0x2C:
				self = .INC_IYL
			case 0x2D:
				self = .DEC_IYL
			case 0x2E:
				self = .LD_IYL_n(data.read(offset))
				offset += 1
			case 0x34:
				self = .INC_$IY_d(data.read(offset))
				offset += 1
			case 0x35:
				self = .DEC_$IY_d(data.read(offset))
				offset += 1
			case 0x36:
				self = .LD_$IY_d_n(data.read(offset))
				offset += 1
			case 0x39:
				self = .ADD_IY_SP
			case 0x46:
				self = .LD_B_$IY_d(data.read(offset))
				offset += 1
			case 0x4E:
				self = .LD_C_$IY_d(data.read(offset))
				offset += 1
			case 0x56:
				self = .LD_D_$IY_d(data.read(offset))
				offset += 1
			case 0x5E:
				self = .LD_E_$IY_d(data.read(offset))
				offset += 1
			case 0x66:
				self = .LD_H_$IY_d(data.read(offset))
				offset += 1
			case 0x6E:
				self = .LD_L_$IY_d(data.read(offset))
				offset += 1
			case 0x70:
				self = .LD_$IY_d_B(data.read(offset))
				offset += 1
			case 0x71:
				self = .LD_$IY_d_C(data.read(offset))
				offset += 1
			case 0x72:
				self = .LD_$IY_d_D(data.read(offset))
				offset += 1
			case 0x73:
				self = .LD_$IY_d_E(data.read(offset))
				offset += 1
			case 0x74:
				self = .LD_$IY_d_H(data.read(offset))
				offset += 1
			case 0x75:
				self = .LD_$IY_d_L(data.read(offset))
				offset += 1
			case 0x77:
				self = .LD_$IY_d_A(data.read(offset))
				offset += 1
			case 0x7E:
				self = .LD_A_$IY_d(data.read(offset))
				offset += 1
			case 0x86:
				self = .ADD_A_$IY_d(data.read(offset))
				offset += 1
			case 0x8E:
				self = .ADC_A_$IY_d(data.read(offset))
				offset += 1
			case 0x96:
				self = .SUB_$IY_d(data.read(offset))
				offset += 1
			case 0x9E:
				self = .SBC_A_$IY_d(data.read(offset))
				offset += 1
			case 0xA6:
				self = .AND_$IY_d(data.read(offset))
				offset += 1
			case 0xAE:
				self = .XOR_$IY_d(data.read(offset))
				offset += 1
			case 0xB6:
				self = .OR_$IY_d(data.read(offset))
				offset += 1
			case 0xBE:
				self = .CP_$IY_d(data.read(offset))
				offset += 1
			case 0xCB:
				self = .CB(IYBitInstruction(from: data, offset: &offset))
			default:
				assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .ADD_IY_BC:
				return [0x09]
			case .ADD_IY_DE:
				return [0x19]
			case .LD_IY_nn(let value):
				return [0x21, value.high, value.low]
			case .LD_$nn_IY(let value):
				return [0x22, value.high, value.low]
			case .INC_IY:
				return [0x23]
			case .INC_IYH:
				return [0x24]
			case .DEC_IYH:
				return [0x25]
			case .LD_IYH_n(let value):
				return [0x26, value]
			case .ADD_IY_IY:
				return [0x29]
			case .LD_IY_$nn(let value):
				return [0x2A, value.high, value.low]
			case .DEC_IY:
				return [0x2B]
			case .INC_IYL:
				return [0x2C]
			case .DEC_IYL:
				return [0x2D]
			case .LD_IYL_n(let value):
				return [0x2E, value]
			case .INC_$IY_d(let value):
				return [0x34, value]
			case .DEC_$IY_d(let value):
				return [0x35, value]
			case .LD_$IY_d_n(let value):
				return [0x36, value]
			case .ADD_IY_SP:
				return [0x39]
			case .LD_B_$IY_d(let value):
				return [0x46, value]
			case .LD_C_$IY_d(let value):
				return [0x4E, value]
			case .LD_D_$IY_d(let value):
				return [0x56, value]
			case .LD_E_$IY_d(let value):
				return [0x5E, value]
			case .LD_H_$IY_d(let value):
				return [0x66, value]
			case .LD_L_$IY_d(let value):
				return [0x6E, value]
			case .LD_$IY_d_B(let value):
				return [0x70, value]
			case .LD_$IY_d_C(let value):
				return [0x71, value]
			case .LD_$IY_d_D(let value):
				return [0x72, value]
			case .LD_$IY_d_E(let value):
				return [0x73, value]
			case .LD_$IY_d_H(let value):
				return [0x74, value]
			case .LD_$IY_d_L(let value):
				return [0x75, value]
			case .LD_$IY_d_A(let value):
				return [0x77, value]
			case .LD_A_$IY_d(let value):
				return [0x7E, value]
			case .ADD_A_$IY_d(let value):
				return [0x86, value]
			case .ADC_A_$IY_d(let value):
				return [0x8E, value]
			case .SUB_$IY_d(let value):
				return [0x96, value]
			case .SBC_A_$IY_d(let value):
				return [0x9E, value]
			case .AND_$IY_d(let value):
				return [0xA6, value]
			case .XOR_$IY_d(let value):
				return [0xAE, value]
			case .OR_$IY_d(let value):
				return [0xB6, value]
			case .CP_$IY_d(let value):
				return [0xBE, value]
			case .CB(let instruction):
				return [0xCB] + instruction.bytes
			case .unknown(let byte):
				return [byte]
		}
	}

	public var description: String {
		switch self {
			case .ADD_IY_BC:
				return "Add BC to IY"
			case .ADD_IY_DE:
				return "Add DE to IY"
			case .LD_IY_nn:
				return "Load 16-bit immediate into IY"
			case .LD_$nn_IY:
				return "Store IY in memory at address nn"
			case .INC_IY:
				return "Increment IY"
			case .INC_IYH:
				return "Increment IYH"
			case .DEC_IYH:
				return "Decrement IYH"
			case .LD_IYH_n:
				return "Load 8-bit immediate into IYH"
			case .ADD_IY_IY:
				return "Add IY to IY"
			case .LD_IY_$nn:
				return "Load IY from memory at address nn"
			case .DEC_IY:
				return "Decrement IY"
			case .INC_IYL:
				return "Increment IYL"
			case .DEC_IYL:
				return "Decrement IYL"
			case .LD_IYL_n:
				return "Load 8-bit immediate into IYL"
			case .INC_$IY_d:
				return "Increment value at memory IY+d"
			case .DEC_$IY_d:
				return "Decrement value at memory IY+d"
			case .LD_$IY_d_n:
				return "Load 8-bit immediate into memory IY+d"
			case .ADD_IY_SP:
				return "Add SP to IY"
			case .LD_B_$IY_d:
				return "Load value at memory IY+d into B"
			case .LD_C_$IY_d:
				return "Load value at memory IY+d into C"
			case .LD_D_$IY_d:
				return "Load value at memory IY+d into D"
			case .LD_E_$IY_d:
				return "Load value at memory IY+d into E"
			case .LD_H_$IY_d:
				return "Load value at memory IY+d into H"
			case .LD_L_$IY_d:
				return "Load value at memory IY+d into L"
			case .LD_$IY_d_B:
				return "Store B in memory at address IY+d"
			case .LD_$IY_d_C:
				return "Store C in memory at address IY+d"
			case .LD_$IY_d_D:
				return "Store D in memory at address IY+d"
			case .LD_$IY_d_E:
				return "Store E in memory at address IY+d"
			case .LD_$IY_d_H:
				return "Store H in memory at address IY+d"
			case .LD_$IY_d_L:
				return "Store L in memory at address IY+d"
			case .LD_$IY_d_A:
				return "Store A in memory at address IY+d"
			case .LD_A_$IY_d:
				return "Load value at memory IY+d into A"
			case .ADD_A_$IY_d:
				return "Add value at memory IY+d to A"
			case .ADC_A_$IY_d:
				return "Add value at memory IY+d with carry to A"
			case .SUB_$IY_d:
				return "Subtract value at memory IY+d from A"
			case .SBC_A_$IY_d:
				return "Subtract value at memory IY+d with borrow from A"
			case .AND_$IY_d:
				return "Logical AND value at memory IY+d with A"
			case .XOR_$IY_d:
				return "Logical XOR value at memory IY+d with A"
			case .OR_$IY_d:
				return "Logical OR value at memory IY+d with A"
			case .CP_$IY_d:
				return "Compare value at memory IY+d with A"
			case .CB:
				return "CB prefix"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
		switch self {
			case .ADD_IY_BC:
				return "ADD IY,BC"
			case .ADD_IY_DE:
				return "ADD IY,DE"
			case .LD_IY_nn:
				return "LD IY,nn"
			case .LD_$nn_IY:
				return "LD (nn),IY"
			case .INC_IY:
				return "INC IY"
			case .INC_IYH:
				return "INC IYH"
			case .DEC_IYH:
				return "DEC IYH"
			case .LD_IYH_n:
				return "LD IYH,n"
			case .ADD_IY_IY:
				return "ADD IY,IY"
			case .LD_IY_$nn:
				return "LD IY,(nn)"
			case .DEC_IY:
				return "DEC IY"
			case .INC_IYL:
				return "INC IYL"
			case .DEC_IYL:
				return "DEC IYL"
			case .LD_IYL_n:
				return "LD IYL,n"
			case .INC_$IY_d:
				return "INC (IY+d)"
			case .DEC_$IY_d:
				return "DEC (IY+d)"
			case .LD_$IY_d_n:
				return "LD (IY+d),n"
			case .ADD_IY_SP:
				return "ADD IY,SP"
			case .LD_B_$IY_d:
				return "LD B,(IY+d)"
			case .LD_C_$IY_d:
				return "LD C,(IY+d)"
			case .LD_D_$IY_d:
				return "LD D,(IY+d)"
			case .LD_E_$IY_d:
				return "LD E,(IY+d)"
			case .LD_H_$IY_d:
				return "LD H,(IY+d)"
			case .LD_L_$IY_d:
				return "LD L,(IY+d)"
			case .LD_$IY_d_B:
				return "LD (IY+d),B"
			case .LD_$IY_d_C:
				return "LD (IY+d),C"
			case .LD_$IY_d_D:
				return "LD (IY+d),D"
			case .LD_$IY_d_E:
				return "LD (IY+d),E"
			case .LD_$IY_d_H:
				return "LD (IY+d),H"
			case .LD_$IY_d_L:
				return "LD (IY+d),L"
			case .LD_$IY_d_A:
				return "LD (IY+d),A"
			case .LD_A_$IY_d:
				return "LD A,(IY+d)"
			case .ADD_A_$IY_d:
				return "ADD A,(IY+d)"
			case .ADC_A_$IY_d:
				return "ADC A,(IY+d)"
			case .SUB_$IY_d:
				return "SUB (IY+d)"
			case .SBC_A_$IY_d:
				return "SBC A,(IY+d)"
			case .AND_$IY_d:
				return "AND (IY+d)"
			case .XOR_$IY_d:
				return "XOR (IY+d)"
			case .OR_$IY_d:
				return "OR (IY+d)"
			case .CP_$IY_d:
				return "CP (IY+d)"
			case .CB(let instruction):
				return "CB" + " " + instruction.mnemonic
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .ADD_IY_BC:
				return 1
			case .ADD_IY_DE:
				return 1
			case .LD_IY_nn:
				return 3
			case .LD_$nn_IY:
				return 3
			case .INC_IY:
				return 1
			case .INC_IYH:
				return 1
			case .DEC_IYH:
				return 1
			case .LD_IYH_n:
				return 2
			case .ADD_IY_IY:
				return 1
			case .LD_IY_$nn:
				return 3
			case .DEC_IY:
				return 1
			case .INC_IYL:
				return 1
			case .DEC_IYL:
				return 1
			case .LD_IYL_n:
				return 2
			case .INC_$IY_d:
				return 2
			case .DEC_$IY_d:
				return 2
			case .LD_$IY_d_n:
				return 2
			case .ADD_IY_SP:
				return 1
			case .LD_B_$IY_d:
				return 2
			case .LD_C_$IY_d:
				return 2
			case .LD_D_$IY_d:
				return 2
			case .LD_E_$IY_d:
				return 2
			case .LD_H_$IY_d:
				return 2
			case .LD_L_$IY_d:
				return 2
			case .LD_$IY_d_B:
				return 2
			case .LD_$IY_d_C:
				return 2
			case .LD_$IY_d_D:
				return 2
			case .LD_$IY_d_E:
				return 2
			case .LD_$IY_d_H:
				return 2
			case .LD_$IY_d_L:
				return 2
			case .LD_$IY_d_A:
				return 2
			case .LD_A_$IY_d:
				return 2
			case .ADD_A_$IY_d:
				return 2
			case .ADC_A_$IY_d:
				return 2
			case .SUB_$IY_d:
				return 2
			case .SBC_A_$IY_d:
				return 2
			case .AND_$IY_d:
				return 2
			case .XOR_$IY_d:
				return 2
			case .OR_$IY_d:
				return 2
			case .CP_$IY_d:
				return 2
			case .CB(let instruction):
				return instruction.size + 1
			case .unknown:
				return 1
		}
	}
}

extension IYInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x09:
				self = .ADD_IY_BC
			case 0x19:
				self = .ADD_IY_DE
			case 0x21:
				self = .LD_IY_nn(try unpacker.unpack(UInt16.self))
			case 0x22:
				self = .LD_$nn_IY(try unpacker.unpack(UInt16.self))
			case 0x23:
				self = .INC_IY
			case 0x24:
				self = .INC_IYH
			case 0x25:
				self = .DEC_IYH
			case 0x26:
				self = .LD_IYH_n(try unpacker.unpack(UInt8.self))
			case 0x29:
				self = .ADD_IY_IY
			case 0x2A:
				self = .LD_IY_$nn(try unpacker.unpack(UInt16.self))
			case 0x2B:
				self = .DEC_IY
			case 0x2C:
				self = .INC_IYL
			case 0x2D:
				self = .DEC_IYL
			case 0x2E:
				self = .LD_IYL_n(try unpacker.unpack(UInt8.self))
			case 0x34:
				self = .INC_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x35:
				self = .DEC_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x36:
				self = .LD_$IY_d_n(try unpacker.unpack(UInt8.self))
			case 0x39:
				self = .ADD_IY_SP
			case 0x46:
				self = .LD_B_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x4E:
				self = .LD_C_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x56:
				self = .LD_D_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x5E:
				self = .LD_E_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x66:
				self = .LD_H_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x6E:
				self = .LD_L_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x70:
				self = .LD_$IY_d_B(try unpacker.unpack(UInt8.self))
			case 0x71:
				self = .LD_$IY_d_C(try unpacker.unpack(UInt8.self))
			case 0x72:
				self = .LD_$IY_d_D(try unpacker.unpack(UInt8.self))
			case 0x73:
				self = .LD_$IY_d_E(try unpacker.unpack(UInt8.self))
			case 0x74:
				self = .LD_$IY_d_H(try unpacker.unpack(UInt8.self))
			case 0x75:
				self = .LD_$IY_d_L(try unpacker.unpack(UInt8.self))
			case 0x77:
				self = .LD_$IY_d_A(try unpacker.unpack(UInt8.self))
			case 0x7E:
				self = .LD_A_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x86:
				self = .ADD_A_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x8E:
				self = .ADC_A_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x96:
				self = .SUB_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x9E:
				self = .SBC_A_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xA6:
				self = .AND_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xAE:
				self = .XOR_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xB6:
				self = .OR_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xBE:
				self = .CP_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xCB:
				self = .CB(try IYBitInstruction(from: &unpacker))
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

extension IYInstruction: Sendable {

}
