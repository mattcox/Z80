//
//  IYBitInstruction.swift
//  Z80
//
//  Created by Matt Cox on 29/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum IYBitInstruction {
/// Rotate value at memory IY+d left.
///
/// **Mnemonic**: `RLC (IY+d)`
///
/// **Cycles**: ?
///
	case RLC_$IY_d(_ displacement: Int8)

/// Rotate value at memory IY+d right.
///
/// **Mnemonic**: `RRC (IY+d)`
///
/// **Cycles**: ?
///
	case RRC_$IY_d(_ displacement: Int8)

/// Rotate value at memory IY+d left through carry.
///
/// **Mnemonic**: `RL (IY+d)`
///
/// **Cycles**: ?
///
	case RL_$IY_d(_ displacement: Int8)

/// Rotate value at memory IY+d right through carry.
///
/// **Mnemonic**: `RR (IY+d)`
///
/// **Cycles**: ?
///
	case RR_$IY_d(_ displacement: Int8)

/// Shift value at memory IY+d left arithmetic.
///
/// **Mnemonic**: `SLA (IY+d)`
///
/// **Cycles**: ?
///
	case SLA_$IY_d(_ displacement: Int8)

/// Shift value at memory IY+d right arithmetic.
///
/// **Mnemonic**: `SRA (IY+d)`
///
/// **Cycles**: ?
///
	case SRA_$IY_d(_ displacement: Int8)

/// Shift value at memory IY+d right logical.
///
/// **Mnemonic**: `SRL (IY+d)`
///
/// **Cycles**: ?
///
	case SRL_$IY_d(_ displacement: Int8)

/// Test bit 0 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 0,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_0_$IY_d(_ displacement: Int8)

/// Test bit 1 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 1,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_1_$IY_d(_ displacement: Int8)

/// Test bit 2 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 2,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_2_$IY_d(_ displacement: Int8)

/// Test bit 3 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 3,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_3_$IY_d(_ displacement: Int8)

/// Test bit 4 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 4,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_4_$IY_d(_ displacement: Int8)

/// Test bit 5 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 5,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_5_$IY_d(_ displacement: Int8)

/// Test bit 6 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 6,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_6_$IY_d(_ displacement: Int8)

/// Test bit 7 of value at memory IY+d.
///
/// **Mnemonic**: `BIT 7,(IY+d)`
///
/// **Cycles**: ?
///
	case BIT_7_$IY_d(_ displacement: Int8)

/// Reset bit 0 of value at memory IY+d.
///
/// **Mnemonic**: `RES 0,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_0_$IY_d(_ displacement: Int8)

/// Reset bit 1 of value at memory IY+d.
///
/// **Mnemonic**: `RES 1,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_1_$IY_d(_ displacement: Int8)

/// Reset bit 2 of value at memory IY+d.
///
/// **Mnemonic**: `RES 2,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_2_$IY_d(_ displacement: Int8)

/// Reset bit 3 of value at memory IY+d.
///
/// **Mnemonic**: `RES 3,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_3_$IY_d(_ displacement: Int8)

/// Reset bit 4 of value at memory IY+d.
///
/// **Mnemonic**: `RES 4,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_4_$IY_d(_ displacement: Int8)

/// Reset bit 5 of value at memory IY+d.
///
/// **Mnemonic**: `RES 5,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_5_$IY_d(_ displacement: Int8)

/// Reset bit 6 of value at memory IY+d.
///
/// **Mnemonic**: `RES 6,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_6_$IY_d(_ displacement: Int8)

/// Reset bit 7 of value at memory IY+d.
///
/// **Mnemonic**: `RES 7,(IY+d)`
///
/// **Cycles**: ?
///
	case RES_7_$IY_d(_ displacement: Int8)

/// Set bit 0 of value at memory IY+d.
///
/// **Mnemonic**: `SET 0,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_0_$IY_d(_ displacement: Int8)

/// Set bit 1 of value at memory IY+d.
///
/// **Mnemonic**: `SET 1,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_1_$IY_d(_ displacement: Int8)

/// Set bit 2 of value at memory IY+d.
///
/// **Mnemonic**: `SET 2,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_2_$IY_d(_ displacement: Int8)

/// Set bit 3 of value at memory IY+d.
///
/// **Mnemonic**: `SET 3,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_3_$IY_d(_ displacement: Int8)

/// Set bit 4 of value at memory IY+d.
///
/// **Mnemonic**: `SET 4,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_4_$IY_d(_ displacement: Int8)

/// Set bit 5 of value at memory IY+d.
///
/// **Mnemonic**: `SET 5,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_5_$IY_d(_ displacement: Int8)

/// Set bit 6 of value at memory IY+d.
///
/// **Mnemonic**: `SET 6,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_6_$IY_d(_ displacement: Int8)

/// Set bit 7 of value at memory IY+d.
///
/// **Mnemonic**: `SET 7,(IY+d)`
///
/// **Cycles**: ?
///
	case SET_7_$IY_d(_ displacement: Int8)
	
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

extension IYBitInstruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x06:
				self = .RLC_$IY_d(data.read(offset))
				offset += 1
			case 0x0E:
				self = .RRC_$IY_d(data.read(offset))
				offset += 1
			case 0x16:
				self = .RL_$IY_d(data.read(offset))
				offset += 1
			case 0x1E:
				self = .RR_$IY_d(data.read(offset))
				offset += 1
			case 0x26:
				self = .SLA_$IY_d(data.read(offset))
				offset += 1
			case 0x2E:
				self = .SRA_$IY_d(data.read(offset))
				offset += 1
			case 0x3E:
				self = .SRL_$IY_d(data.read(offset))
				offset += 1
			case 0x46:
				self = .BIT_0_$IY_d(data.read(offset))
				offset += 1
			case 0x4E:
				self = .BIT_1_$IY_d(data.read(offset))
				offset += 1
			case 0x56:
				self = .BIT_2_$IY_d(data.read(offset))
				offset += 1
			case 0x5E:
				self = .BIT_3_$IY_d(data.read(offset))
				offset += 1
			case 0x66:
				self = .BIT_4_$IY_d(data.read(offset))
				offset += 1
			case 0x6E:
				self = .BIT_5_$IY_d(data.read(offset))
				offset += 1
			case 0x76:
				self = .BIT_6_$IY_d(data.read(offset))
				offset += 1
			case 0x7E:
				self = .BIT_7_$IY_d(data.read(offset))
				offset += 1
			case 0x86:
				self = .RES_0_$IY_d(data.read(offset))
				offset += 1
			case 0x8E:
				self = .RES_1_$IY_d(data.read(offset))
				offset += 1
			case 0x96:
				self = .RES_2_$IY_d(data.read(offset))
				offset += 1
			case 0x9E:
				self = .RES_3_$IY_d(data.read(offset))
				offset += 1
			case 0xA6:
				self = .RES_4_$IY_d(data.read(offset))
				offset += 1
			case 0xAE:
				self = .RES_5_$IY_d(data.read(offset))
				offset += 1
			case 0xB6:
				self = .RES_6_$IY_d(data.read(offset))
				offset += 1
			case 0xBE:
				self = .RES_7_$IY_d(data.read(offset))
				offset += 1
			case 0xC6:
				self = .SET_0_$IY_d(data.read(offset))
				offset += 1
			case 0xCE:
				self = .SET_1_$IY_d(data.read(offset))
				offset += 1
			case 0xD6:
				self = .SET_2_$IY_d(data.read(offset))
				offset += 1
			case 0xDE:
				self = .SET_3_$IY_d(data.read(offset))
				offset += 1
			case 0xE6:
				self = .SET_4_$IY_d(data.read(offset))
				offset += 1
			case 0xEE:
				self = .SET_5_$IY_d(data.read(offset))
				offset += 1
			case 0xF6:
				self = .SET_6_$IY_d(data.read(offset))
				offset += 1
			case 0xFE:
				self = .SET_7_$IY_d(data.read(offset))
				offset += 1
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .RLC_$IY_d(let displacement):
				return [0x06] + displacement.bytes
			case .RRC_$IY_d(let displacement):
				return [0x0E] + displacement.bytes
			case .RL_$IY_d(let displacement):
				return [0x16] + displacement.bytes
			case .RR_$IY_d(let displacement):
				return [0x1E] + displacement.bytes
			case .SLA_$IY_d(let displacement):
				return [0x26] + displacement.bytes
			case .SRA_$IY_d(let displacement):
				return [0x2E] + displacement.bytes
			case .SRL_$IY_d(let displacement):
				return [0x3E] + displacement.bytes
			case .BIT_0_$IY_d(let displacement):
				return [0x46] + displacement.bytes
			case .BIT_1_$IY_d(let displacement):
				return [0x4E] + displacement.bytes
			case .BIT_2_$IY_d(let displacement):
				return [0x56] + displacement.bytes
			case .BIT_3_$IY_d(let displacement):
				return [0x5E] + displacement.bytes
			case .BIT_4_$IY_d(let displacement):
				return [0x66] + displacement.bytes
			case .BIT_5_$IY_d(let displacement):
				return [0x6E] + displacement.bytes
			case .BIT_6_$IY_d(let displacement):
				return [0x76] + displacement.bytes
			case .BIT_7_$IY_d(let displacement):
				return [0x7E] + displacement.bytes
			case .RES_0_$IY_d(let displacement):
				return [0x86] + displacement.bytes
			case .RES_1_$IY_d(let displacement):
				return [0x8E] + displacement.bytes
			case .RES_2_$IY_d(let displacement):
				return [0x96] + displacement.bytes
			case .RES_3_$IY_d(let displacement):
				return [0x9E] + displacement.bytes
			case .RES_4_$IY_d(let displacement):
				return [0xA6] + displacement.bytes
			case .RES_5_$IY_d(let displacement):
				return [0xAE] + displacement.bytes
			case .RES_6_$IY_d(let displacement):
				return [0xB6] + displacement.bytes
			case .RES_7_$IY_d(let displacement):
				return [0xBE] + displacement.bytes
			case .SET_0_$IY_d(let displacement):
				return [0xC6] + displacement.bytes
			case .SET_1_$IY_d(let displacement):
				return [0xCE] + displacement.bytes
			case .SET_2_$IY_d(let displacement):
				return [0xD6] + displacement.bytes
			case .SET_3_$IY_d(let displacement):
				return [0xDE] + displacement.bytes
			case .SET_4_$IY_d(let displacement):
				return [0xE6] + displacement.bytes
			case .SET_5_$IY_d(let displacement):
				return [0xEE] + displacement.bytes
			case .SET_6_$IY_d(let displacement):
				return [0xF6] + displacement.bytes
			case .SET_7_$IY_d(let displacement):
				return [0xFE] + displacement.bytes
			case .unknown(let byte):
				return [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension IYBitInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .RLC_$IY_d(let displacement):
					return "RLC (IY+\(String(format:"0x%02X", displacement)))"
				case .RRC_$IY_d(let displacement):
					return "RRC (IY+\(String(format:"0x%02X", displacement)))"
				case .RL_$IY_d(let displacement):
					return "RL (IY+\(String(format:"0x%02X", displacement)))"
				case .RR_$IY_d(let displacement):
					return "RR (IY+\(String(format:"0x%02X", displacement)))"
				case .SLA_$IY_d(let displacement):
					return "SLA (IY+\(String(format:"0x%02X", displacement)))"
				case .SRA_$IY_d(let displacement):
					return "SRA (IY+\(String(format:"0x%02X", displacement)))"
				case .SRL_$IY_d(let displacement):
					return "SRL (IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_0_$IY_d(let displacement):
					return "BIT 0,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_1_$IY_d(let displacement):
					return "BIT 1,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_2_$IY_d(let displacement):
					return "BIT 2,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_3_$IY_d(let displacement):
					return "BIT 3,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_4_$IY_d(let displacement):
					return "BIT 4,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_5_$IY_d(let displacement):
					return "BIT 5,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_6_$IY_d(let displacement):
					return "BIT 6,(IY+\(String(format:"0x%02X", displacement)))"
				case .BIT_7_$IY_d(let displacement):
					return "BIT 7,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_0_$IY_d(let displacement):
					return "RES 0,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_1_$IY_d(let displacement):
					return "RES 1,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_2_$IY_d(let displacement):
					return "RES 2,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_3_$IY_d(let displacement):
					return "RES 3,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_4_$IY_d(let displacement):
					return "RES 4,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_5_$IY_d(let displacement):
					return "RES 5,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_6_$IY_d(let displacement):
					return "RES 6,(IY+\(String(format:"0x%02X", displacement)))"
				case .RES_7_$IY_d(let displacement):
					return "RES 7,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_0_$IY_d(let displacement):
					return "SET 0,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_1_$IY_d(let displacement):
					return "SET 1,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_2_$IY_d(let displacement):
					return "SET 2,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_3_$IY_d(let displacement):
					return "SET 3,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_4_$IY_d(let displacement):
					return "SET 4,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_5_$IY_d(let displacement):
					return "SET 5,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_6_$IY_d(let displacement):
					return "SET 6,(IY+\(String(format:"0x%02X", displacement)))"
				case .SET_7_$IY_d(let displacement):
					return "SET 7,(IY+\(String(format:"0x%02X", displacement)))"
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
		}
	}
}

extension IYBitInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x06:
				self = .RLC_$IY_d(try unpacker.unpack(Int8.self))
			case 0x0E:
				self = .RRC_$IY_d(try unpacker.unpack(Int8.self))
			case 0x16:
				self = .RL_$IY_d(try unpacker.unpack(Int8.self))
			case 0x1E:
				self = .RR_$IY_d(try unpacker.unpack(Int8.self))
			case 0x26:
				self = .SLA_$IY_d(try unpacker.unpack(Int8.self))
			case 0x2E:
				self = .SRA_$IY_d(try unpacker.unpack(Int8.self))
			case 0x3E:
				self = .SRL_$IY_d(try unpacker.unpack(Int8.self))
			case 0x46:
				self = .BIT_0_$IY_d(try unpacker.unpack(Int8.self))
			case 0x4E:
				self = .BIT_1_$IY_d(try unpacker.unpack(Int8.self))
			case 0x56:
				self = .BIT_2_$IY_d(try unpacker.unpack(Int8.self))
			case 0x5E:
				self = .BIT_3_$IY_d(try unpacker.unpack(Int8.self))
			case 0x66:
				self = .BIT_4_$IY_d(try unpacker.unpack(Int8.self))
			case 0x6E:
				self = .BIT_5_$IY_d(try unpacker.unpack(Int8.self))
			case 0x76:
				self = .BIT_6_$IY_d(try unpacker.unpack(Int8.self))
			case 0x7E:
				self = .BIT_7_$IY_d(try unpacker.unpack(Int8.self))
			case 0x86:
				self = .RES_0_$IY_d(try unpacker.unpack(Int8.self))
			case 0x8E:
				self = .RES_1_$IY_d(try unpacker.unpack(Int8.self))
			case 0x96:
				self = .RES_2_$IY_d(try unpacker.unpack(Int8.self))
			case 0x9E:
				self = .RES_3_$IY_d(try unpacker.unpack(Int8.self))
			case 0xA6:
				self = .RES_4_$IY_d(try unpacker.unpack(Int8.self))
			case 0xAE:
				self = .RES_5_$IY_d(try unpacker.unpack(Int8.self))
			case 0xB6:
				self = .RES_6_$IY_d(try unpacker.unpack(Int8.self))
			case 0xBE:
				self = .RES_7_$IY_d(try unpacker.unpack(Int8.self))
			case 0xC6:
				self = .SET_0_$IY_d(try unpacker.unpack(Int8.self))
			case 0xCE:
				self = .SET_1_$IY_d(try unpacker.unpack(Int8.self))
			case 0xD6:
				self = .SET_2_$IY_d(try unpacker.unpack(Int8.self))
			case 0xDE:
				self = .SET_3_$IY_d(try unpacker.unpack(Int8.self))
			case 0xE6:
				self = .SET_4_$IY_d(try unpacker.unpack(Int8.self))
			case 0xEE:
				self = .SET_5_$IY_d(try unpacker.unpack(Int8.self))
			case 0xF6:
				self = .SET_6_$IY_d(try unpacker.unpack(Int8.self))
			case 0xFE:
				self = .SET_7_$IY_d(try unpacker.unpack(Int8.self))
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

extension IYBitInstruction: Sendable {

}
