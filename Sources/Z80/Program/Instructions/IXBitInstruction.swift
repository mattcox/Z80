//
//  IXBitInstruction.swift
//  Z80
//
//  Created by Matt Cox on 29/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum IXBitInstruction {
/// Rotate value at memory IX+d left.
///
/// **Mnemonic**: `RLC (IX+d)`
///
/// **Cycles**: ?
///
	case RLC_$IX_d(_ displacement: Int8)

/// Rotate value at memory IX+d right.
///
/// **Mnemonic**: `RRC (IX+d)`
///
/// **Cycles**: ?
///
	case RRC_$IX_d(_ displacement: Int8)

/// Rotate value at memory IX+d left through carry.
///
/// **Mnemonic**: `RL (IX+d)`
///
/// **Cycles**: ?
///
	case RL_$IX_d(_ displacement: Int8)

/// Rotate value at memory IX+d right through carry.
///
/// **Mnemonic**: `RR (IX+d)`
///
/// **Cycles**: ?
///
	case RR_$IX_d(_ displacement: Int8)

/// Shift value at memory IX+d left arithmetic.
///
/// **Mnemonic**: `SLA (IX+d)`
///
/// **Cycles**: ?
///
	case SLA_$IX_d(_ displacement: Int8)

/// Shift value at memory IX+d right arithmetic.
///
/// **Mnemonic**: `SRA (IX+d)`
///
/// **Cycles**: ?
///
	case SRA_$IX_d(_ displacement: Int8)

/// Shift value at memory IX+d right logical.
///
/// **Mnemonic**: `SRL (IX+d)`
///
/// **Cycles**: ?
///
	case SRL_$IX_d(_ displacement: Int8)

/// Test bit 0 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 0,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_0_$IX_d(_ displacement: Int8)

/// Test bit 1 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 1,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_1_$IX_d(_ displacement: Int8)

/// Test bit 2 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 2,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_2_$IX_d(_ displacement: Int8)

/// Test bit 3 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 3,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_3_$IX_d(_ displacement: Int8)

/// Test bit 4 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 4,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_4_$IX_d(_ displacement: Int8)

/// Test bit 5 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 5,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_5_$IX_d(_ displacement: Int8)

/// Test bit 6 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 6,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_6_$IX_d(_ displacement: Int8)

/// Test bit 7 of value at memory IX+d.
///
/// **Mnemonic**: `BIT 7,(IX+d)`
///
/// **Cycles**: ?
///
	case BIT_7_$IX_d(_ displacement: Int8)

/// Reset bit 0 of value at memory IX+d.
///
/// **Mnemonic**: `RES 0,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_0_$IX_d(_ displacement: Int8)

/// Reset bit 1 of value at memory IX+d.
///
/// **Mnemonic**: `RES 1,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_1_$IX_d(_ displacement: Int8)

/// Reset bit 2 of value at memory IX+d.
///
/// **Mnemonic**: `RES 2,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_2_$IX_d(_ displacement: Int8)

/// Reset bit 3 of value at memory IX+d.
///
/// **Mnemonic**: `RES 3,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_3_$IX_d(_ displacement: Int8)

/// Reset bit 4 of value at memory IX+d.
///
/// **Mnemonic**: `RES 4,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_4_$IX_d(_ displacement: Int8)

/// Reset bit 5 of value at memory IX+d.
///
/// **Mnemonic**: `RES 5,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_5_$IX_d(_ displacement: Int8)

/// Reset bit 6 of value at memory IX+d.
///
/// **Mnemonic**: `RES 6,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_6_$IX_d(_ displacement: Int8)

/// Reset bit 7 of value at memory IX+d.
///
/// **Mnemonic**: `RES 7,(IX+d)`
///
/// **Cycles**: ?
///
	case RES_7_$IX_d(_ displacement: Int8)

/// Set bit 0 of value at memory IX+d.
///
/// **Mnemonic**: `SET 0,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_0_$IX_d(_ displacement: Int8)

/// Set bit 1 of value at memory IX+d.
///
/// **Mnemonic**: `SET 1,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_1_$IX_d(_ displacement: Int8)

/// Set bit 2 of value at memory IX+d.
///
/// **Mnemonic**: `SET 2,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_2_$IX_d(_ displacement: Int8)

/// Set bit 3 of value at memory IX+d.
///
/// **Mnemonic**: `SET 3,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_3_$IX_d(_ displacement: Int8)

/// Set bit 4 of value at memory IX+d.
///
/// **Mnemonic**: `SET 4,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_4_$IX_d(_ displacement: Int8)

/// Set bit 5 of value at memory IX+d.
///
/// **Mnemonic**: `SET 5,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_5_$IX_d(_ displacement: Int8)

/// Set bit 6 of value at memory IX+d.
///
/// **Mnemonic**: `SET 6,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_6_$IX_d(_ displacement: Int8)

/// Set bit 7 of value at memory IX+d.
///
/// **Mnemonic**: `SET 7,(IX+d)`
///
/// **Cycles**: ?
///
	case SET_7_$IX_d(_ displacement: Int8)
	
/// An unknown instruction.
///
/// This is mostly used when deserialising instructions from memory. The
/// data for the instruction is maintained, even though the instruction
/// itself does not map to a known operation.
///
/// Unsupported instructions are treated as a ``NOP`` instruction.
///
	case unknown(displacement: Int8, byte: UInt8)
}

extension IXBitInstruction {
	public init(from data: Data, offset: inout Int) {
		let displacement: Int8 = data.read(offset)
		let byte = data[offset]
		offset += 2
		switch byte {
			case 0x06:
				self = .RLC_$IX_d(displacement)
			case 0x0E:
				self = .RRC_$IX_d(displacement)
			case 0x16:
				self = .RL_$IX_d(displacement)
			case 0x1E:
				self = .RR_$IX_d(displacement)
			case 0x26:
				self = .SLA_$IX_d(displacement)
			case 0x2E:
				self = .SRA_$IX_d(displacement)
			case 0x3E:
				self = .SRL_$IX_d(displacement)
			case 0x46:
				self = .BIT_0_$IX_d(displacement)
			case 0x4E:
				self = .BIT_1_$IX_d(displacement)
			case 0x56:
				self = .BIT_2_$IX_d(displacement)
			case 0x5E:
				self = .BIT_3_$IX_d(displacement)
			case 0x66:
				self = .BIT_4_$IX_d(displacement)
			case 0x6E:
				self = .BIT_5_$IX_d(displacement)
			case 0x76:
				self = .BIT_6_$IX_d(displacement)
			case 0x7E:
				self = .BIT_7_$IX_d(displacement)
			case 0x86:
				self = .RES_0_$IX_d(displacement)
			case 0x8E:
				self = .RES_1_$IX_d(displacement)
			case 0x96:
				self = .RES_2_$IX_d(displacement)
			case 0x9E:
				self = .RES_3_$IX_d(displacement)
			case 0xA6:
				self = .RES_4_$IX_d(displacement)
			case 0xAE:
				self = .RES_5_$IX_d(displacement)
			case 0xB6:
				self = .RES_6_$IX_d(displacement)
			case 0xBE:
				self = .RES_7_$IX_d(displacement)
			case 0xC6:
				self = .SET_0_$IX_d(displacement)
			case 0xCE:
				self = .SET_1_$IX_d(displacement)
			case 0xD6:
				self = .SET_2_$IX_d(displacement)
			case 0xDE:
				self = .SET_3_$IX_d(displacement)
			case 0xE6:
				self = .SET_4_$IX_d(displacement)
			case 0xEE:
				self = .SET_5_$IX_d(displacement)
			case 0xF6:
				self = .SET_6_$IX_d(displacement)
			case 0xFE:
				self = .SET_7_$IX_d(displacement)
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(displacement: displacement, byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .RLC_$IX_d(let displacement):
				return displacement.bytes + [0x06]
			case .RRC_$IX_d(let displacement):
				return displacement.bytes + [0x0E]
			case .RL_$IX_d(let displacement):
				return displacement.bytes + [0x16]
			case .RR_$IX_d(let displacement):
				return displacement.bytes + [0x1E]
			case .SLA_$IX_d(let displacement):
				return displacement.bytes + [0x26]
			case .SRA_$IX_d(let displacement):
				return displacement.bytes + [0x2E]
			case .SRL_$IX_d(let displacement):
				return displacement.bytes + [0x3E]
			case .BIT_0_$IX_d(let displacement):
				return displacement.bytes + [0x46]
			case .BIT_1_$IX_d(let displacement):
				return displacement.bytes + [0x4E]
			case .BIT_2_$IX_d(let displacement):
				return displacement.bytes + [0x56]
			case .BIT_3_$IX_d(let displacement):
				return displacement.bytes + [0x5E]
			case .BIT_4_$IX_d(let displacement):
				return displacement.bytes + [0x66]
			case .BIT_5_$IX_d(let displacement):
				return displacement.bytes + [0x6E]
			case .BIT_6_$IX_d(let displacement):
				return displacement.bytes + [0x76]
			case .BIT_7_$IX_d(let displacement):
				return displacement.bytes + [0x7E]
			case .RES_0_$IX_d(let displacement):
				return displacement.bytes + [0x86]
			case .RES_1_$IX_d(let displacement):
				return displacement.bytes + [0x8E]
			case .RES_2_$IX_d(let displacement):
				return displacement.bytes + [0x96]
			case .RES_3_$IX_d(let displacement):
				return displacement.bytes + [0x9E]
			case .RES_4_$IX_d(let displacement):
				return displacement.bytes + [0xA6]
			case .RES_5_$IX_d(let displacement):
				return displacement.bytes + [0xAE]
			case .RES_6_$IX_d(let displacement):
				return displacement.bytes + [0xB6]
			case .RES_7_$IX_d(let displacement):
				return displacement.bytes + [0xBE]
			case .SET_0_$IX_d(let displacement):
				return displacement.bytes + [0xC6]
			case .SET_1_$IX_d(let displacement):
				return displacement.bytes + [0xCE]
			case .SET_2_$IX_d(let displacement):
				return displacement.bytes + [0xD6]
			case .SET_3_$IX_d(let displacement):
				return displacement.bytes + [0xDE]
			case .SET_4_$IX_d(let displacement):
				return displacement.bytes + [0xE6]
			case .SET_5_$IX_d(let displacement):
				return displacement.bytes + [0xEE]
			case .SET_6_$IX_d(let displacement):
				return displacement.bytes + [0xF6]
			case .SET_7_$IX_d(let displacement):
				return displacement.bytes + [0xFE]
			case .unknown(let displacement, let byte):
				return displacement.bytes + [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension IXBitInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .RLC_$IX_d(let displacement):
					return "RLC (IX+\(String(format:"0x%02X", displacement)))"
				case .RRC_$IX_d(let displacement):
					return "RRC (IX+\(String(format:"0x%02X", displacement)))"
				case .RL_$IX_d(let displacement):
					return "RL (IX+\(String(format:"0x%02X", displacement)))"
				case .RR_$IX_d(let displacement):
					return "RR (IX+\(String(format:"0x%02X", displacement)))"
				case .SLA_$IX_d(let displacement):
					return "SLA (IX+\(String(format:"0x%02X", displacement)))"
				case .SRA_$IX_d(let displacement):
					return "SRA (IX+\(String(format:"0x%02X", displacement)))"
				case .SRL_$IX_d(let displacement):
					return "SRL (IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_0_$IX_d(let displacement):
					return "BIT 0,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_1_$IX_d(let displacement):
					return "BIT 1,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_2_$IX_d(let displacement):
					return "BIT 2,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_3_$IX_d(let displacement):
					return "BIT 3,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_4_$IX_d(let displacement):
					return "BIT 4,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_5_$IX_d(let displacement):
					return "BIT 5,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_6_$IX_d(let displacement):
					return "BIT 6,(IX+\(String(format:"0x%02X", displacement)))"
				case .BIT_7_$IX_d(let displacement):
					return "BIT 7,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_0_$IX_d(let displacement):
					return "RES 0,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_1_$IX_d(let displacement):
					return "RES 1,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_2_$IX_d(let displacement):
					return "RES 2,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_3_$IX_d(let displacement):
					return "RES 3,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_4_$IX_d(let displacement):
					return "RES 4,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_5_$IX_d(let displacement):
					return "RES 5,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_6_$IX_d(let displacement):
					return "RES 6,(IX+\(String(format:"0x%02X", displacement)))"
				case .RES_7_$IX_d(let displacement):
					return "RES 7,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_0_$IX_d(let displacement):
					return "SET 0,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_1_$IX_d(let displacement):
					return "SET 1,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_2_$IX_d(let displacement):
					return "SET 2,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_3_$IX_d(let displacement):
					return "SET 3,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_4_$IX_d(let displacement):
					return "SET 4,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_5_$IX_d(let displacement):
					return "SET 5,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_6_$IX_d(let displacement):
					return "SET 6,(IX+\(String(format:"0x%02X", displacement)))"
				case .SET_7_$IX_d(let displacement):
					return "SET 7,(IX+\(String(format:"0x%02X", displacement)))"
				case .unknown(let displacement, let byte):
					return "UNKNOWN=\(String(format:"0x%02X", displacement)),\(String(format:"0x%02X", byte))"
			}
		}
	}
}

extension IXBitInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let displacement = try unpacker.unpack(Int8.self)
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x06:
				self = .RLC_$IX_d(displacement)
			case 0x0E:
				self = .RRC_$IX_d(displacement)
			case 0x16:
				self = .RL_$IX_d(displacement)
			case 0x1E:
				self = .RR_$IX_d(displacement)
			case 0x26:
				self = .SLA_$IX_d(displacement)
			case 0x2E:
				self = .SRA_$IX_d(displacement)
			case 0x3E:
				self = .SRL_$IX_d(displacement)
			case 0x46:
				self = .BIT_0_$IX_d(displacement)
			case 0x4E:
				self = .BIT_1_$IX_d(displacement)
			case 0x56:
				self = .BIT_2_$IX_d(displacement)
			case 0x5E:
				self = .BIT_3_$IX_d(displacement)
			case 0x66:
				self = .BIT_4_$IX_d(displacement)
			case 0x6E:
				self = .BIT_5_$IX_d(displacement)
			case 0x76:
				self = .BIT_6_$IX_d(displacement)
			case 0x7E:
				self = .BIT_7_$IX_d(displacement)
			case 0x86:
				self = .RES_0_$IX_d(displacement)
			case 0x8E:
				self = .RES_1_$IX_d(displacement)
			case 0x96:
				self = .RES_2_$IX_d(displacement)
			case 0x9E:
				self = .RES_3_$IX_d(displacement)
			case 0xA6:
				self = .RES_4_$IX_d(displacement)
			case 0xAE:
				self = .RES_5_$IX_d(displacement)
			case 0xB6:
				self = .RES_6_$IX_d(displacement)
			case 0xBE:
				self = .RES_7_$IX_d(displacement)
			case 0xC6:
				self = .SET_0_$IX_d(displacement)
			case 0xCE:
				self = .SET_1_$IX_d(displacement)
			case 0xD6:
				self = .SET_2_$IX_d(displacement)
			case 0xDE:
				self = .SET_3_$IX_d(displacement)
			case 0xE6:
				self = .SET_4_$IX_d(displacement)
			case 0xEE:
				self = .SET_5_$IX_d(displacement)
			case 0xF6:
				self = .SET_6_$IX_d(displacement)
			case 0xFE:
				self = .SET_7_$IX_d(displacement)
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(displacement: displacement, byte: byte)
		}
	}

	public func pack(to packer: inout Packer) throws {
		for byte in self.bytes {
			try packer.pack(byte)
		}
	}
}

extension IXBitInstruction: Sendable {

}
