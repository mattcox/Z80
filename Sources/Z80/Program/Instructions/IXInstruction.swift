//
//  IXInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum IXInstruction {
/// Add BC to IX.
///
/// **Mnemonic**: `ADD IX,BC`
///
/// **Cycles**: ?
///
	case ADD_IX_BC

/// Add DE to IX.
///
/// **Mnemonic**: `ADD IX,DE`
///
/// **Cycles**: ?
///
	case ADD_IX_DE

/// Load 16-bit immediate into IX.
///
/// **Mnemonic**: `LD IX,nn`
///
/// **Cycles**: ?
///
	case LD_IX_nn(_ immediate: UInt16)

/// Store IX in memory at address nn.
///
/// **Mnemonic**: `LD (nn),IX`
///
/// **Cycles**: ?
///
	case LD_$nn_IX(_ address: UInt16)

/// Increment IX.
///
/// **Mnemonic**: `INC IX`
///
/// **Cycles**: ?
///
	case INC_IX

/// Increment IXH.
///
/// **Mnemonic**: `INC IXH`
///
/// **Cycles**: ?
///
	case INC_IXH

/// Decrement IXH.
///
/// **Mnemonic**: `DEC IXH`
///
/// **Cycles**: ?
///
	case DEC_IXH

/// Load 8-bit immediate into IXH.
///
/// **Mnemonic**: `LD IXH,n`
///
/// **Cycles**: ?
///
	case LD_IXH_n(_ immediate: UInt8)

/// Add IX to IX.
///
/// **Mnemonic**: `ADD IX,IX`
///
/// **Cycles**: ?
///
	case ADD_IX_IX

/// Load IX from memory at address nn.
///
/// **Mnemonic**: `LD IX,(nn)`
///
/// **Cycles**: ?
///
	case LD_IX_$nn(_ address: UInt16)

/// Decrement IX.
///
/// **Mnemonic**: `DEC IX`
///
/// **Cycles**: ?
///
	case DEC_IX

/// Increment IXL.
///
/// **Mnemonic**: `INC IXL`
///
/// **Cycles**: ?
///
	case INC_IXL

/// Decrement IXL.
///
/// **Mnemonic**: `DEC IXL`
///
/// **Cycles**: ?
///
	case DEC_IXL

/// Load 8-bit immediate into IXL.
///
/// **Mnemonic**: `LD IXL,n`
///
/// **Cycles**: ?
///
	case LD_IXL_n(_ immediate: UInt8)

/// Increment value at memory IX+d.
///
/// **Mnemonic**: `INC (IX+d)`
///
/// **Cycles**: ?
///
	case INC_$IX_d(_ displacement: Int8)

/// Decrement value at memory IX+d.
///
/// **Mnemonic**: `DEC (IX+d)`
///
/// **Cycles**: ?
///
	case DEC_$IX_d(_ displacement: Int8)

/// Load 8-bit immediate into memory IX+d.
///
/// **Mnemonic**: `LD (IX+d),n`
///
/// **Cycles**: ?
///
	case LD_$IX_d_n(_ displacement: Int8, _ immediate: UInt8)

/// Add SP to IX.
///
/// **Mnemonic**: `ADD IX,SP`
///
/// **Cycles**: ?
///
	case ADD_IX_SP

/// Load value at memory IX+d into B.
///
/// **Mnemonic**: `LD B,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_B_$IX_d(_ displacement: Int8)

/// Load value at memory IX+d into C.
///
/// **Mnemonic**: `LD C,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_C_$IX_d(_ displacement: Int8)

/// Load value at memory IX+d into D.
///
/// **Mnemonic**: `LD D,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_D_$IX_d(_ displacement: Int8)

/// Load value at memory IX+d into E.
///
/// **Mnemonic**: `LD E,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_E_$IX_d(_ displacement: Int8)

/// Load value at memory IX+d into H.
///
/// **Mnemonic**: `LD H,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_H_$IX_d(_ displacement: Int8)

/// Load value at memory IX+d into L.
///
/// **Mnemonic**: `LD L,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_L_$IX_d(_ displacement: Int8)

/// Store B in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),B`
///
/// **Cycles**: ?
///
	case LD_$IX_d_B(_ displacement: Int8)

/// Store C in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),C`
///
/// **Cycles**: ?
///
	case LD_$IX_d_C(_ displacement: Int8)

/// Store D in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),D`
///
/// **Cycles**: ?
///
	case LD_$IX_d_D(_ displacement: Int8)

/// Store E in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),E`
///
/// **Cycles**: ?
///
	case LD_$IX_d_E(_ displacement: Int8)

/// Store H in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),H`
///
/// **Cycles**: ?
///
	case LD_$IX_d_H(_ displacement: Int8)

/// Store L in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),L`
///
/// **Cycles**: ?
///
	case LD_$IX_d_L(_ displacement: Int8)

/// Store A in memory at address IX+d.
///
/// **Mnemonic**: `LD (IX+d),A`
///
/// **Cycles**: ?
///
	case LD_$IX_d_A(_ displacement: Int8)

/// Load value at memory IX+d into A.
///
/// **Mnemonic**: `LD A,(IX+d)`
///
/// **Cycles**: ?
///
	case LD_A_$IX_d(_ displacement: Int8)

/// Add value at memory IX+d to A.
///
/// **Mnemonic**: `ADD A,(IX+d)`
///
/// **Cycles**: ?
///
	case ADD_A_$IX_d(_ displacement: Int8)

/// Add value at memory IX+d with carry to A.
///
/// **Mnemonic**: `ADC A,(IX+d)`
///
/// **Cycles**: ?
///
	case ADC_A_$IX_d(_ displacement: Int8)

/// Subtract value at memory IX+d from A.
///
/// **Mnemonic**: `SUB (IX+d)`
///
/// **Cycles**: ?
///
	case SUB_$IX_d(_ displacement: Int8)

/// Subtract value at memory IX+d with borrow from A.
///
/// **Mnemonic**: `SBC A,(IX+d)`
///
/// **Cycles**: ?
///
	case SBC_A_$IX_d(_ displacement: Int8)

/// Logical AND value at memory IX+d with A.
///
/// **Mnemonic**: `AND (IX+d)`
///
/// **Cycles**: ?
///
	case AND_$IX_d(_ displacement: Int8)

/// Logical XOR value at memory IX+d with A.
///
/// **Mnemonic**: `XOR (IX+d)`
///
/// **Cycles**: ?
///
	case XOR_$IX_d(_ displacement: Int8)

/// Logical OR value at memory IX+d with A.
///
/// **Mnemonic**: `OR (IX+d)`
///
/// **Cycles**: ?
///
	case OR_$IX_d(_ displacement: Int8)

/// Compare value at memory IX+d with A.
///
/// **Mnemonic**: `CP (IX+d)`
///
/// **Cycles**: ?
///
	case CP_$IX_d(_ displacement: Int8)
	
/// CB prefix.
///
/// **Mnemonic**: `CB prefix`
///
/// **Cycles**: ?
///
	case CB(_ instruction: IXBitInstruction)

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
				self = .LD_$IX_d_n(data.read(offset), data.read(offset+1))
				offset += 2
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
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .ADD_IX_BC:
				return [0x09]
			case .ADD_IX_DE:
				return [0x19]
			case .LD_IX_nn(let immediate):
				return [0x21, immediate.high, immediate.low]
			case .LD_$nn_IX(let address):
				return [0x22, address.high, address.low]
			case .INC_IX:
				return [0x23]
			case .INC_IXH:
				return [0x24]
			case .DEC_IXH:
				return [0x25]
			case .LD_IXH_n(let immediate):
				return [0x26, immediate]
			case .ADD_IX_IX:
				return [0x29]
			case .LD_IX_$nn(let address):
				return [0x2A, address.high, address.low]
			case .DEC_IX:
				return [0x2B]
			case .INC_IXL:
				return [0x2C]
			case .DEC_IXL:
				return [0x2D]
			case .LD_IXL_n(let immediate):
				return [0x2E, immediate]
			case .INC_$IX_d(let displacement):
				return [0x34] + displacement.bytes
			case .DEC_$IX_d(let displacement):
				return [0x35] + displacement.bytes
			case .LD_$IX_d_n(let displacement, let immediate):
				return [0x36] + displacement.bytes + [immediate]
			case .ADD_IX_SP:
				return [0x39]
			case .LD_B_$IX_d(let displacement):
				return [0x46] + displacement.bytes
			case .LD_C_$IX_d(let displacement):
				return [0x4E] + displacement.bytes
			case .LD_D_$IX_d(let displacement):
				return [0x56] + displacement.bytes
			case .LD_E_$IX_d(let displacement):
				return [0x5E] + displacement.bytes
			case .LD_H_$IX_d(let displacement):
				return [0x66] + displacement.bytes
			case .LD_L_$IX_d(let displacement):
				return [0x6E] + displacement.bytes
			case .LD_$IX_d_B(let displacement):
				return [0x70] + displacement.bytes
			case .LD_$IX_d_C(let displacement):
				return [0x71] + displacement.bytes
			case .LD_$IX_d_D(let displacement):
				return [0x72] + displacement.bytes
			case .LD_$IX_d_E(let displacement):
				return [0x73] + displacement.bytes
			case .LD_$IX_d_H(let displacement):
				return [0x74] + displacement.bytes
			case .LD_$IX_d_L(let displacement):
				return [0x75] + displacement.bytes
			case .LD_$IX_d_A(let displacement):
				return [0x77] + displacement.bytes
			case .LD_A_$IX_d(let displacement):
				return [0x7E] + displacement.bytes
			case .ADD_A_$IX_d(let displacement):
				return [0x86] + displacement.bytes
			case .ADC_A_$IX_d(let displacement):
				return [0x8E] + displacement.bytes
			case .SUB_$IX_d(let displacement):
				return [0x96] + displacement.bytes
			case .SBC_A_$IX_d(let displacement):
				return [0x9E] + displacement.bytes
			case .AND_$IX_d(let displacement):
				return [0xA6] + displacement.bytes
			case .XOR_$IX_d(let displacement):
				return [0xAE] + displacement.bytes
			case .OR_$IX_d(let displacement):
				return [0xB6] + displacement.bytes
			case .CP_$IX_d(let displacement):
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

extension IXInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .ADD_IX_BC:
					return "ADD IX,BC"
				case .ADD_IX_DE:
					return "ADD IX,DE"
				case .LD_IX_nn(let immediate):
					return "LD IX,\(String(format:"0x%02X", immediate))"
				case .LD_$nn_IX(let address):
					return "LD (\(String(format:"0x%02X", address))),IX"
				case .INC_IX:
					return "INC IX"
				case .INC_IXH:
					return "INC IXH"
				case .DEC_IXH:
					return "DEC IXH"
				case .LD_IXH_n(let immediate):
					return "LD IXH,\(String(format:"0x%02X", immediate))"
				case .ADD_IX_IX:
					return "ADD IX,IX"
				case .LD_IX_$nn(let address):
					return "LD IX,(\(String(format:"0x%02X", address)))"
				case .DEC_IX:
					return "DEC IX"
				case .INC_IXL:
					return "INC IXL"
				case .DEC_IXL:
					return "DEC IXL"
				case .LD_IXL_n(let immediate):
					return "LD IXL,\(String(format:"0x%02X", immediate))"
				case .INC_$IX_d(let displacement):
					return "INC (IX+\(String(format:"0x%02X", displacement)))"
				case .DEC_$IX_d(let displacement):
					return "DEC (IX+\(String(format:"0x%02X", displacement)))"
				case .LD_$IX_d_n(let displacement, let immediate):
					return "LD (IX+\(String(format:"0x%02X", displacement))),\(String(format:"0x%02X", immediate))"
				case .ADD_IX_SP:
					return "ADD IX,SP"
				case .LD_B_$IX_d(let displacement):
					return "LD B,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_C_$IX_d(let displacement):
					return "LD C,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_D_$IX_d(let displacement):
					return "LD D,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_E_$IX_d(let displacement):
					return "LD E,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_H_$IX_d(let displacement):
					return "LD H,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_L_$IX_d(let displacement):
					return "LD L,(IX+\(String(format:"0x%02X", displacement)))"
				case .LD_$IX_d_B(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),B"
				case .LD_$IX_d_C(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),C"
				case .LD_$IX_d_D(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),D"
				case .LD_$IX_d_E(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),E"
				case .LD_$IX_d_H(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),H"
				case .LD_$IX_d_L(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),L"
				case .LD_$IX_d_A(let displacement):
					return "LD (IX+\(String(format:"0x%02X", displacement))),A"
				case .LD_A_$IX_d(let displacement):
					return "LD A,(IX+\(String(format:"0x%02X", displacement)))"
				case .ADD_A_$IX_d(let displacement):
					return "ADD A,(IX+\(String(format:"0x%02X", displacement)))"
				case .ADC_A_$IX_d(let displacement):
					return "ADC A,(IX+\(String(format:"0x%02X", displacement)))"
				case .SUB_$IX_d(let displacement):
					return "SUB (IX+\(String(format:"0x%02X", displacement)))"
				case .SBC_A_$IX_d(let displacement):
					return "SBC A,(IX+\(String(format:"0x%02X", displacement)))"
				case .AND_$IX_d(let displacement):
					return "AND (IX+\(String(format:"0x%02X", displacement)))"
				case .XOR_$IX_d(let displacement):
					return "XOR (IX+\(String(format:"0x%02X", displacement)))"
				case .OR_$IX_d(let displacement):
					return "OR (IX+\(String(format:"0x%02X", displacement)))"
				case .CP_$IX_d(let displacement):
					return "CP (IX+\(String(format:"0x%02X", displacement)))"
				case .CB(let instruction):
					return try "CB" + " " + instruction.disassembled
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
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
				self = .INC_$IX_d(try unpacker.unpack(Int8.self))
			case 0x35:
				self = .DEC_$IX_d(try unpacker.unpack(Int8.self))
			case 0x36:
				self = .LD_$IX_d_n(try unpacker.unpack(Int8.self), try unpacker.unpack(UInt8.self))
			case 0x39:
				self = .ADD_IX_SP
			case 0x46:
				self = .LD_B_$IX_d(try unpacker.unpack(Int8.self))
			case 0x4E:
				self = .LD_C_$IX_d(try unpacker.unpack(Int8.self))
			case 0x56:
				self = .LD_D_$IX_d(try unpacker.unpack(Int8.self))
			case 0x5E:
				self = .LD_E_$IX_d(try unpacker.unpack(Int8.self))
			case 0x66:
				self = .LD_H_$IX_d(try unpacker.unpack(Int8.self))
			case 0x6E:
				self = .LD_L_$IX_d(try unpacker.unpack(Int8.self))
			case 0x70:
				self = .LD_$IX_d_B(try unpacker.unpack(Int8.self))
			case 0x71:
				self = .LD_$IX_d_C(try unpacker.unpack(Int8.self))
			case 0x72:
				self = .LD_$IX_d_D(try unpacker.unpack(Int8.self))
			case 0x73:
				self = .LD_$IX_d_E(try unpacker.unpack(Int8.self))
			case 0x74:
				self = .LD_$IX_d_H(try unpacker.unpack(Int8.self))
			case 0x75:
				self = .LD_$IX_d_L(try unpacker.unpack(Int8.self))
			case 0x77:
				self = .LD_$IX_d_A(try unpacker.unpack(Int8.self))
			case 0x7E:
				self = .LD_A_$IX_d(try unpacker.unpack(Int8.self))
			case 0x86:
				self = .ADD_A_$IX_d(try unpacker.unpack(Int8.self))
			case 0x8E:
				self = .ADC_A_$IX_d(try unpacker.unpack(Int8.self))
			case 0x96:
				self = .SUB_$IX_d(try unpacker.unpack(Int8.self))
			case 0x9E:
				self = .SBC_A_$IX_d(try unpacker.unpack(Int8.self))
			case 0xA6:
				self = .AND_$IX_d(try unpacker.unpack(Int8.self))
			case 0xAE:
				self = .XOR_$IX_d(try unpacker.unpack(Int8.self))
			case 0xB6:
				self = .OR_$IX_d(try unpacker.unpack(Int8.self))
			case 0xBE:
				self = .CP_$IX_d(try unpacker.unpack(Int8.self))
			case 0xCB:
				self = .CB(try IXBitInstruction(from: &unpacker))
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

extension IXInstruction: Sendable {

}
