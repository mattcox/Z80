//
//  IYBitInstruction.swift
//  Z80
//
//  Created by Matt Cox on 29/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum IYBitInstruction {
	case RLC_$IY_d(_ value: UInt8)
	case RRC_$IY_d(_ value: UInt8)
	case RL_$IY_d(_ value: UInt8)
	case RR_$IY_d(_ value: UInt8)
	case SLA_$IY_d(_ value: UInt8)
	case SRA_$IY_d(_ value: UInt8)
	case SRL_$IY_d(_ value: UInt8)
	case BIT_0_$IY_d(_ value: UInt8)
	case BIT_1_$IY_d(_ value: UInt8)
	case BIT_2_$IY_d(_ value: UInt8)
	case BIT_3_$IY_d(_ value: UInt8)
	case BIT_4_$IY_d(_ value: UInt8)
	case BIT_5_$IY_d(_ value: UInt8)
	case BIT_6_$IY_d(_ value: UInt8)
	case BIT_7_$IY_d(_ value: UInt8)
	case RES_0_$IY_d(_ value: UInt8)
	case RES_1_$IY_d(_ value: UInt8)
	case RES_2_$IY_d(_ value: UInt8)
	case RES_3_$IY_d(_ value: UInt8)
	case RES_4_$IY_d(_ value: UInt8)
	case RES_5_$IY_d(_ value: UInt8)
	case RES_6_$IY_d(_ value: UInt8)
	case RES_7_$IY_d(_ value: UInt8)
	case SET_0_$IY_d(_ value: UInt8)
	case SET_1_$IY_d(_ value: UInt8)
	case SET_2_$IY_d(_ value: UInt8)
	case SET_3_$IY_d(_ value: UInt8)
	case SET_4_$IY_d(_ value: UInt8)
	case SET_5_$IY_d(_ value: UInt8)
	case SET_6_$IY_d(_ value: UInt8)
	case SET_7_$IY_d(_ value: UInt8)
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
				assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .RLC_$IY_d(let value):
				return [0x06, value]
			case .RRC_$IY_d(let value):
				return [0x0E, value]
			case .RL_$IY_d(let value):
				return [0x16, value]
			case .RR_$IY_d(let value):
				return [0x1E, value]
			case .SLA_$IY_d(let value):
				return [0x26, value]
			case .SRA_$IY_d(let value):
				return [0x2E, value]
			case .SRL_$IY_d(let value):
				return [0x3E, value]
			case .BIT_0_$IY_d(let value):
				return [0x46, value]
			case .BIT_1_$IY_d(let value):
				return [0x4E, value]
			case .BIT_2_$IY_d(let value):
				return [0x56, value]
			case .BIT_3_$IY_d(let value):
				return [0x5E, value]
			case .BIT_4_$IY_d(let value):
				return [0x66, value]
			case .BIT_5_$IY_d(let value):
				return [0x6E, value]
			case .BIT_6_$IY_d(let value):
				return [0x76, value]
			case .BIT_7_$IY_d(let value):
				return [0x7E, value]
			case .RES_0_$IY_d(let value):
				return [0x86, value]
			case .RES_1_$IY_d(let value):
				return [0x8E, value]
			case .RES_2_$IY_d(let value):
				return [0x96, value]
			case .RES_3_$IY_d(let value):
				return [0x9E, value]
			case .RES_4_$IY_d(let value):
				return [0xA6, value]
			case .RES_5_$IY_d(let value):
				return [0xAE, value]
			case .RES_6_$IY_d(let value):
				return [0xB6, value]
			case .RES_7_$IY_d(let value):
				return [0xBE, value]
			case .SET_0_$IY_d(let value):
				return [0xC6, value]
			case .SET_1_$IY_d(let value):
				return [0xCE, value]
			case .SET_2_$IY_d(let value):
				return [0xD6, value]
			case .SET_3_$IY_d(let value):
				return [0xDE, value]
			case .SET_4_$IY_d(let value):
				return [0xE6, value]
			case .SET_5_$IY_d(let value):
				return [0xEE, value]
			case .SET_6_$IY_d(let value):
				return [0xF6, value]
			case .SET_7_$IY_d(let value):
				return [0xFE, value]
			case .unknown(let byte):
				return [byte]
		}
	}

	public var description: String {
		switch self {
			case .RLC_$IY_d:
				return "Rotate value at memory IY+d left"
			case .RRC_$IY_d:
				return "Rotate value at memory IY+d right"
			case .RL_$IY_d:
				return "Rotate value at memory IY+d left through carry"
			case .RR_$IY_d:
				return "Rotate value at memory IY+d right through carry"
			case .SLA_$IY_d:
				return "Shift value at memory IY+d left arithmetic"
			case .SRA_$IY_d:
				return "Shift value at memory IY+d right arithmetic"
			case .SRL_$IY_d:
				return "Shift value at memory IY+d right logical"
			case .BIT_0_$IY_d:
				return "Test bit 0 of value at memory IY+d"
			case .BIT_1_$IY_d:
				return "Test bit 1 of value at memory IY+d"
			case .BIT_2_$IY_d:
				return "Test bit 2 of value at memory IY+d"
			case .BIT_3_$IY_d:
				return "Test bit 3 of value at memory IY+d"
			case .BIT_4_$IY_d:
				return "Test bit 4 of value at memory IY+d"
			case .BIT_5_$IY_d:
				return "Test bit 5 of value at memory IY+d"
			case .BIT_6_$IY_d:
				return "Test bit 6 of value at memory IY+d"
			case .BIT_7_$IY_d:
				return "Test bit 7 of value at memory IY+d"
			case .RES_0_$IY_d:
				return "Reset bit 0 of value at memory IY+d"
			case .RES_1_$IY_d:
				return "Reset bit 1 of value at memory IY+d"
			case .RES_2_$IY_d:
				return "Reset bit 2 of value at memory IY+d"
			case .RES_3_$IY_d:
				return "Reset bit 3 of value at memory IY+d"
			case .RES_4_$IY_d:
				return "Reset bit 4 of value at memory IY+d"
			case .RES_5_$IY_d:
				return "Reset bit 5 of value at memory IY+d"
			case .RES_6_$IY_d:
				return "Reset bit 6 of value at memory IY+d"
			case .RES_7_$IY_d:
				return "Reset bit 7 of value at memory IY+d"
			case .SET_0_$IY_d:
				return "Set bit 0 of value at memory IY+d"
			case .SET_1_$IY_d:
				return "Set bit 1 of value at memory IY+d"
			case .SET_2_$IY_d:
				return "Set bit 2 of value at memory IY+d"
			case .SET_3_$IY_d:
				return "Set bit 3 of value at memory IY+d"
			case .SET_4_$IY_d:
				return "Set bit 4 of value at memory IY+d"
			case .SET_5_$IY_d:
				return "Set bit 5 of value at memory IY+d"
			case .SET_6_$IY_d:
				return "Set bit 6 of value at memory IY+d"
			case .SET_7_$IY_d:
				return "Set bit 7 of value at memory IY+d"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
		switch self {
			case .RLC_$IY_d:
				return "RLC (IY+d)"
			case .RRC_$IY_d:
				return "RRC (IY+d)"
			case .RL_$IY_d:
				return "RL (IY+d)"
			case .RR_$IY_d:
				return "RR (IY+d)"
			case .SLA_$IY_d:
				return "SLA (IY+d)"
			case .SRA_$IY_d:
				return "SRA (IY+d)"
			case .SRL_$IY_d:
				return "SRL (IY+d)"
			case .BIT_0_$IY_d:
				return "BIT 0,(IY+d)"
			case .BIT_1_$IY_d:
				return "BIT 1,(IY+d)"
			case .BIT_2_$IY_d:
				return "BIT 2,(IY+d)"
			case .BIT_3_$IY_d:
				return "BIT 3,(IY+d)"
			case .BIT_4_$IY_d:
				return "BIT 4,(IY+d)"
			case .BIT_5_$IY_d:
				return "BIT 5,(IY+d)"
			case .BIT_6_$IY_d:
				return "BIT 6,(IY+d)"
			case .BIT_7_$IY_d:
				return "BIT 7,(IY+d)"
			case .RES_0_$IY_d:
				return "RES 0,(IY+d)"
			case .RES_1_$IY_d:
				return "RES 1,(IY+d)"
			case .RES_2_$IY_d:
				return "RES 2,(IY+d)"
			case .RES_3_$IY_d:
				return "RES 3,(IY+d)"
			case .RES_4_$IY_d:
				return "RES 4,(IY+d)"
			case .RES_5_$IY_d:
				return "RES 5,(IY+d)"
			case .RES_6_$IY_d:
				return "RES 6,(IY+d)"
			case .RES_7_$IY_d:
				return "RES 7,(IY+d)"
			case .SET_0_$IY_d:
				return "SET 0,(IY+d)"
			case .SET_1_$IY_d:
				return "SET 1,(IY+d)"
			case .SET_2_$IY_d:
				return "SET 2,(IY+d)"
			case .SET_3_$IY_d:
				return "SET 3,(IY+d)"
			case .SET_4_$IY_d:
				return "SET 4,(IY+d)"
			case .SET_5_$IY_d:
				return "SET 5,(IY+d)"
			case .SET_6_$IY_d:
				return "SET 6,(IY+d)"
			case .SET_7_$IY_d:
				return "SET 7,(IY+d)"
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .RLC_$IY_d:
				return 2
			case .RRC_$IY_d:
				return 2
			case .RL_$IY_d:
				return 2
			case .RR_$IY_d:
				return 2
			case .SLA_$IY_d:
				return 2
			case .SRA_$IY_d:
				return 2
			case .SRL_$IY_d:
				return 2
			case .BIT_0_$IY_d:
				return 2
			case .BIT_1_$IY_d:
				return 2
			case .BIT_2_$IY_d:
				return 2
			case .BIT_3_$IY_d:
				return 2
			case .BIT_4_$IY_d:
				return 2
			case .BIT_5_$IY_d:
				return 2
			case .BIT_6_$IY_d:
				return 2
			case .BIT_7_$IY_d:
				return 2
			case .RES_0_$IY_d:
				return 2
			case .RES_1_$IY_d:
				return 2
			case .RES_2_$IY_d:
				return 2
			case .RES_3_$IY_d:
				return 2
			case .RES_4_$IY_d:
				return 2
			case .RES_5_$IY_d:
				return 2
			case .RES_6_$IY_d:
				return 2
			case .RES_7_$IY_d:
				return 2
			case .SET_0_$IY_d:
				return 2
			case .SET_1_$IY_d:
				return 2
			case .SET_2_$IY_d:
				return 2
			case .SET_3_$IY_d:
				return 2
			case .SET_4_$IY_d:
				return 2
			case .SET_5_$IY_d:
				return 2
			case .SET_6_$IY_d:
				return 2
			case .SET_7_$IY_d:
				return 2
			case .unknown:
				return 1
		}
	}
}

extension IYBitInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x06:
				self = .RLC_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x0E:
				self = .RRC_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x16:
				self = .RL_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x1E:
				self = .RR_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x26:
				self = .SLA_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x2E:
				self = .SRA_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x3E:
				self = .SRL_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x46:
				self = .BIT_0_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x4E:
				self = .BIT_1_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x56:
				self = .BIT_2_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x5E:
				self = .BIT_3_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x66:
				self = .BIT_4_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x6E:
				self = .BIT_5_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x76:
				self = .BIT_6_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x7E:
				self = .BIT_7_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x86:
				self = .RES_0_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x8E:
				self = .RES_1_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x96:
				self = .RES_2_$IY_d(try unpacker.unpack(UInt8.self))
			case 0x9E:
				self = .RES_3_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xA6:
				self = .RES_4_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xAE:
				self = .RES_5_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xB6:
				self = .RES_6_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xBE:
				self = .RES_7_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xC6:
				self = .SET_0_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xCE:
				self = .SET_1_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xD6:
				self = .SET_2_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xDE:
				self = .SET_3_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xE6:
				self = .SET_4_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xEE:
				self = .SET_5_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xF6:
				self = .SET_6_$IY_d(try unpacker.unpack(UInt8.self))
			case 0xFE:
				self = .SET_7_$IY_d(try unpacker.unpack(UInt8.self))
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

extension IYBitInstruction: Sendable {

}
