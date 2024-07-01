//
//  IYInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum IYInstruction {
/// Add BC to IY.
///
/// **Mnemonic**: `ADD IY,BC`
///
/// **Cycles**: ?
///
	case ADD_IY_BC

/// Add DE to IY.
///
/// **Mnemonic**: `ADD IY,DE`
///
/// **Cycles**: ?
///
	case ADD_IY_DE

/// Load 16-bit immediate into IY.
///
/// **Mnemonic**: `LD IY,nn`
///
/// **Cycles**: ?
///
	case LD_IY_nn(_ immediate: UInt16)

/// Store IY in memory at address nn.
///
/// **Mnemonic**: `LD (nn),IY`
///
/// **Cycles**: ?
///
	case LD_$nn_IY(_ address: UInt16)

/// Increment IY.
///
/// **Mnemonic**: `INC IY`
///
/// **Cycles**: ?
///
	case INC_IY

/// Increment IYH.
///
/// **Mnemonic**: `INC IYH`
///
/// **Cycles**: ?
///
	case INC_IYH

/// Decrement IYH.
///
/// **Mnemonic**: `DEC IYH`
///
/// **Cycles**: ?
///
	case DEC_IYH

/// Load 8-bit immediate into IYH.
///
/// **Mnemonic**: `LD IYH,n`
///
/// **Cycles**: ?
///
	case LD_IYH_n(_ immediate: UInt8)

/// Add IY to IY.
///
/// **Mnemonic**: `ADD IY,IY`
///
/// **Cycles**: ?
///
	case ADD_IY_IY

/// Load IY from memory at address nn.
///
/// **Mnemonic**: `LD IY,(nn)`
///
/// **Cycles**: ?
///
	case LD_IY_$nn(_ address: UInt16)

/// Decrement IY.
///
/// **Mnemonic**: `DEC IY`
///
/// **Cycles**: ?
///
	case DEC_IY

/// Increment IYL.
///
/// **Mnemonic**: `INC IYL`
///
/// **Cycles**: ?
///
	case INC_IYL

/// Decrement IYL.
///
/// **Mnemonic**: `DEC IYL`
///
/// **Cycles**: ?
///
	case DEC_IYL

/// Load 8-bit immediate into IYL.
///
/// **Mnemonic**: `LD IYL,n`
///
/// **Cycles**: ?
///
	case LD_IYL_n(_ immediate: UInt8)

/// Increment value at memory IY+d.
///
/// **Mnemonic**: `INC (IY+d)`
///
/// **Cycles**: ?
///
	case INC_$IY_d(_ displacement: Int8)

/// Decrement value at memory IY+d.
///
/// **Mnemonic**: `DEC (IY+d)`
///
/// **Cycles**: ?
///
	case DEC_$IY_d(_ displacement: Int8)

/// Load 8-bit immediate into memory IY+d.
///
/// **Mnemonic**: `LD (IY+d),n`
///
/// **Cycles**: ?
///
	case LD_$IY_d_n(_ displacement: Int8, _ immediate: UInt8)

/// Add SP to IY.
///
/// **Mnemonic**: `ADD IY,SP`
///
/// **Cycles**: ?
///
	case ADD_IY_SP

/// Load value at memory IY+d into B.
///
/// **Mnemonic**: `LD B,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_B_$IY_d(_ displacement: Int8)

/// Load value at memory IY+d into C.
///
/// **Mnemonic**: `LD C,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_C_$IY_d(_ displacement: Int8)

/// Load value at memory IY+d into D.
///
/// **Mnemonic**: `LD D,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_D_$IY_d(_ displacement: Int8)

/// Load value at memory IY+d into E.
///
/// **Mnemonic**: `LD E,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_E_$IY_d(_ displacement: Int8)

/// Load value at memory IY+d into H.
///
/// **Mnemonic**: `LD H,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_H_$IY_d(_ displacement: Int8)

/// Load value at memory IY+d into L.
///
/// **Mnemonic**: `LD L,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_L_$IY_d(_ displacement: Int8)

/// Store B in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),B`
///
/// **Cycles**: ?
///
	case LD_$IY_d_B(_ displacement: Int8)

/// Store C in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),C`
///
/// **Cycles**: ?
///
	case LD_$IY_d_C(_ displacement: Int8)

/// Store D in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),D`
///
/// **Cycles**: ?
///
	case LD_$IY_d_D(_ displacement: Int8)

/// Store E in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),E`
///
/// **Cycles**: ?
///
	case LD_$IY_d_E(_ displacement: Int8)

/// Store H in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),H`
///
/// **Cycles**: ?
///
	case LD_$IY_d_H(_ displacement: Int8)

/// Store L in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),L`
///
/// **Cycles**: ?
///
	case LD_$IY_d_L(_ displacement: Int8)

/// Store A in memory at address IY+d.
///
/// **Mnemonic**: `LD (IY+d),A`
///
/// **Cycles**: ?
///
	case LD_$IY_d_A(_ displacement: Int8)

/// Load value at memory IY+d into A.
///
/// **Mnemonic**: `LD A,(IY+d)`
///
/// **Cycles**: ?
///
	case LD_A_$IY_d(_ displacement: Int8)

/// Add value at memory IY+d to A.
///
/// **Mnemonic**: `ADD A,(IY+d)`
///
/// **Cycles**: ?
///
	case ADD_A_$IY_d(_ displacement: Int8)

/// Add value at memory IY+d with carry to A.
///
/// **Mnemonic**: `ADC A,(IY+d)`
///
/// **Cycles**: ?
///
	case ADC_A_$IY_d(_ displacement: Int8)

/// Subtract value at memory IY+d from A.
///
/// **Mnemonic**: `SUB (IY+d)`
///
/// **Cycles**: ?
///
	case SUB_$IY_d(_ displacement: Int8)

/// Subtract value at memory IY+d with borrow from A.
///
/// **Mnemonic**: `SBC A,(IY+d)`
///
/// **Cycles**: ?
///
	case SBC_A_$IY_d(_ displacement: Int8)

/// Logical AND value at memory IY+d with A.
///
/// **Mnemonic**: `AND (IY+d)`
///
/// **Cycles**: ?
///
	case AND_$IY_d(_ displacement: Int8)

/// Logical XOR value at memory IY+d with A.
///
/// **Mnemonic**: `XOR (IY+d)`
///
/// **Cycles**: ?
///
	case XOR_$IY_d(_ displacement: Int8)

/// Logical OR value at memory IY+d with A.
///
/// **Mnemonic**: `OR (IY+d)`
///
/// **Cycles**: ?
///
	case OR_$IY_d(_ displacement: Int8)

/// Compare value at memory IY+d with A.
///
/// **Mnemonic**: `CP (IY+d)`
///
/// **Cycles**: ?
///
	case CP_$IY_d(_ displacement: Int8)

/// CB prefix.
///
/// **Mnemonic**: `CB prefix`
///
/// **Cycles**: ?
///
	case CB(_ instruction: IYBitInstruction)

/// An unknown instruction.
///
/// This is mostly used when deserialising instructions from memory. The
/// data for the instruction is maintained, even though the instruction
/// itself does not map to a known operation.
///
/// Unsupported instructions are treated as a ``NOP`` instruction.
///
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
				self = .LD_$IY_d_n(data.read(offset), data.read(offset+1))
				offset += 2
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
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .ADD_IY_BC:
				return [0x09]
			case .ADD_IY_DE:
				return [0x19]
			case .LD_IY_nn(let immediate):
				return [0x21, immediate.high, immediate.low]
			case .LD_$nn_IY(let address):
				return [0x22, address.high, address.low]
			case .INC_IY:
				return [0x23]
			case .INC_IYH:
				return [0x24]
			case .DEC_IYH:
				return [0x25]
			case .LD_IYH_n(let immediate):
				return [0x26, immediate]
			case .ADD_IY_IY:
				return [0x29]
			case .LD_IY_$nn(let address):
				return [0x2A, address.high, address.low]
			case .DEC_IY:
				return [0x2B]
			case .INC_IYL:
				return [0x2C]
			case .DEC_IYL:
				return [0x2D]
			case .LD_IYL_n(let immediate):
				return [0x2E, immediate]
			case .INC_$IY_d(let displacement):
				return [0x34] + displacement.bytes
			case .DEC_$IY_d(let displacement):
				return [0x35] + displacement.bytes
			case .LD_$IY_d_n(let displacement, let immediate):
				return [0x36] + displacement.bytes + [immediate]
			case .ADD_IY_SP:
				return [0x39]
			case .LD_B_$IY_d(let displacement):
				return [0x46] + displacement.bytes
			case .LD_C_$IY_d(let displacement):
				return [0x4E] + displacement.bytes
			case .LD_D_$IY_d(let displacement):
				return [0x56] + displacement.bytes
			case .LD_E_$IY_d(let displacement):
				return [0x5E] + displacement.bytes
			case .LD_H_$IY_d(let displacement):
				return [0x66] + displacement.bytes
			case .LD_L_$IY_d(let displacement):
				return [0x6E] + displacement.bytes
			case .LD_$IY_d_B(let displacement):
				return [0x70] + displacement.bytes
			case .LD_$IY_d_C(let displacement):
				return [0x71] + displacement.bytes
			case .LD_$IY_d_D(let displacement):
				return [0x72] + displacement.bytes
			case .LD_$IY_d_E(let displacement):
				return [0x73] + displacement.bytes
			case .LD_$IY_d_H(let displacement):
				return [0x74] + displacement.bytes
			case .LD_$IY_d_L(let displacement):
				return [0x75] + displacement.bytes
			case .LD_$IY_d_A(let displacement):
				return [0x77] + displacement.bytes
			case .LD_A_$IY_d(let displacement):
				return [0x7E] + displacement.bytes
			case .ADD_A_$IY_d(let displacement):
				return [0x86] + displacement.bytes
			case .ADC_A_$IY_d(let displacement):
				return [0x8E] + displacement.bytes
			case .SUB_$IY_d(let displacement):
				return [0x96] + displacement.bytes
			case .SBC_A_$IY_d(let displacement):
				return [0x9E] + displacement.bytes
			case .AND_$IY_d(let displacement):
				return [0xA6] + displacement.bytes
			case .XOR_$IY_d(let displacement):
				return [0xAE] + displacement.bytes
			case .OR_$IY_d(let displacement):
				return [0xB6] + displacement.bytes
			case .CP_$IY_d(let displacement):
				return [0xBE] + displacement.bytes
			case .CB(let instruction):
				return [0xCB] + instruction.bytes
			case .unknown(let byte):
				return [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension IYInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .ADD_IY_BC:
					return "ADD IY,BC"
				case .ADD_IY_DE:
					return "ADD IY,DE"
				case .LD_IY_nn(let immediate):
					return "LD IY,\(String(format:"0x%02X", immediate))"
				case .LD_$nn_IY(let address):
					return "LD (\(String(format:"0x%02X", address))),IY"
				case .INC_IY:
					return "INC IY"
				case .INC_IYH:
					return "INC IYH"
				case .DEC_IYH:
					return "DEC IYH"
				case .LD_IYH_n(let immediate):
					return "LD IYH,\(String(format:"0x%02X", immediate))"
				case .ADD_IY_IY:
					return "ADD IY,IY"
				case .LD_IY_$nn(let address):
					return "LD IY,(\(String(format:"0x%02X", address)))"
				case .DEC_IY:
					return "DEC IY"
				case .INC_IYL:
					return "INC IYL"
				case .DEC_IYL:
					return "DEC IYL"
				case .LD_IYL_n(let immediate):
					return "LD IYL,\(String(format:"0x%02X", immediate))"
				case .INC_$IY_d(let displacement):
					return "INC (IY+\(String(format:"0x%02X", displacement)))"
				case .DEC_$IY_d(let displacement):
					return "DEC (IY+\(String(format:"0x%02X", displacement)))"
				case .LD_$IY_d_n(let displacement, let immediate):
					return "LD (IY+\(String(format:"0x%02X", displacement))),\(String(format:"0x%02X", immediate))"
				case .ADD_IY_SP:
					return "ADD IY,SP"
				case .LD_B_$IY_d(let displacement):
					return "LD B,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_C_$IY_d(let displacement):
					return "LD C,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_D_$IY_d(let displacement):
					return "LD D,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_E_$IY_d(let displacement):
					return "LD E,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_H_$IY_d(let displacement):
					return "LD H,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_L_$IY_d(let displacement):
					return "LD L,(IY+\(String(format:"0x%02X", displacement)))"
				case .LD_$IY_d_B(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),B"
				case .LD_$IY_d_C(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),C"
				case .LD_$IY_d_D(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),D"
				case .LD_$IY_d_E(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),E"
				case .LD_$IY_d_H(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),H"
				case .LD_$IY_d_L(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),L"
				case .LD_$IY_d_A(let displacement):
					return "LD (IY+\(String(format:"0x%02X", displacement))),A"
				case .LD_A_$IY_d(let displacement):
					return "LD A,(IY+\(String(format:"0x%02X", displacement)))"
				case .ADD_A_$IY_d(let displacement):
					return "ADD A,(IY+\(String(format:"0x%02X", displacement)))"
				case .ADC_A_$IY_d(let displacement):
					return "ADC A,(IY+\(String(format:"0x%02X", displacement)))"
				case .SUB_$IY_d(let displacement):
					return "SUB (IY+\(String(format:"0x%02X", displacement)))"
				case .SBC_A_$IY_d(let displacement):
					return "SBC A,(IY+\(String(format:"0x%02X", displacement)))"
				case .AND_$IY_d(let displacement):
					return "AND (IY+\(String(format:"0x%02X", displacement)))"
				case .XOR_$IY_d(let displacement):
					return "XOR (IY+\(String(format:"0x%02X", displacement)))"
				case .OR_$IY_d(let displacement):
					return "OR (IY+\(String(format:"0x%02X", displacement)))"
				case .CP_$IY_d(let displacement):
					return "CP (IY+\(String(format:"0x%02X", displacement)))"
				case .CB(let instruction):
					return try "CB" + " " + instruction.disassembled
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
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
				self = .INC_$IY_d(try unpacker.unpack(Int8.self))
			case 0x35:
				self = .DEC_$IY_d(try unpacker.unpack(Int8.self))
			case 0x36:
				self = .LD_$IY_d_n(try unpacker.unpack(Int8.self), try unpacker.unpack(UInt8.self))
			case 0x39:
				self = .ADD_IY_SP
			case 0x46:
				self = .LD_B_$IY_d(try unpacker.unpack(Int8.self))
			case 0x4E:
				self = .LD_C_$IY_d(try unpacker.unpack(Int8.self))
			case 0x56:
				self = .LD_D_$IY_d(try unpacker.unpack(Int8.self))
			case 0x5E:
				self = .LD_E_$IY_d(try unpacker.unpack(Int8.self))
			case 0x66:
				self = .LD_H_$IY_d(try unpacker.unpack(Int8.self))
			case 0x6E:
				self = .LD_L_$IY_d(try unpacker.unpack(Int8.self))
			case 0x70:
				self = .LD_$IY_d_B(try unpacker.unpack(Int8.self))
			case 0x71:
				self = .LD_$IY_d_C(try unpacker.unpack(Int8.self))
			case 0x72:
				self = .LD_$IY_d_D(try unpacker.unpack(Int8.self))
			case 0x73:
				self = .LD_$IY_d_E(try unpacker.unpack(Int8.self))
			case 0x74:
				self = .LD_$IY_d_H(try unpacker.unpack(Int8.self))
			case 0x75:
				self = .LD_$IY_d_L(try unpacker.unpack(Int8.self))
			case 0x77:
				self = .LD_$IY_d_A(try unpacker.unpack(Int8.self))
			case 0x7E:
				self = .LD_A_$IY_d(try unpacker.unpack(Int8.self))
			case 0x86:
				self = .ADD_A_$IY_d(try unpacker.unpack(Int8.self))
			case 0x8E:
				self = .ADC_A_$IY_d(try unpacker.unpack(Int8.self))
			case 0x96:
				self = .SUB_$IY_d(try unpacker.unpack(Int8.self))
			case 0x9E:
				self = .SBC_A_$IY_d(try unpacker.unpack(Int8.self))
			case 0xA6:
				self = .AND_$IY_d(try unpacker.unpack(Int8.self))
			case 0xAE:
				self = .XOR_$IY_d(try unpacker.unpack(Int8.self))
			case 0xB6:
				self = .OR_$IY_d(try unpacker.unpack(Int8.self))
			case 0xBE:
				self = .CP_$IY_d(try unpacker.unpack(Int8.self))
			case 0xCB:
				self = .CB(try IYBitInstruction(from: &unpacker))
			default:
				//assertionFailure("Unexpected byte")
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
