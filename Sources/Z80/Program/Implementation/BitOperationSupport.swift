//
//  BitOperationSupport.swift
//  Z80
//
//  Created by Codex on 2026-03-30.
//

import EmulatorKit

enum BitOperationTarget: Equatable {
	case register(UInt8)
	case memory
}

enum BitOperationSupport {
	static func operationY(for opcodeByte: UInt8) -> UInt8 {
		(opcodeByte >> 3) & 0x07
	}

	static func targetZ(for opcodeByte: UInt8) -> UInt8 {
		opcodeByte & 0x07
	}

	static func group(for opcodeByte: UInt8) -> UInt8 {
		opcodeByte >> 6
	}

	static func target(from z: UInt8) -> BitOperationTarget {
		if z == 0x06 {
			return .memory
		}
		return .register(z)
	}

	static func readRegister(code: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		switch code {
			case 0x00: return virtualMachine.processor.registers.B.value
			case 0x01: return virtualMachine.processor.registers.C.value
			case 0x02: return virtualMachine.processor.registers.D.value
			case 0x03: return virtualMachine.processor.registers.E.value
			case 0x04: return virtualMachine.processor.registers.H.value
			case 0x05: return virtualMachine.processor.registers.L.value
			case 0x07: return virtualMachine.processor.registers.A.value
			default: return 0
		}
	}

	static func writeRegister(code: UInt8, value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		switch code {
			case 0x00: virtualMachine.processor.registers.B.value = value
			case 0x01: virtualMachine.processor.registers.C.value = value
			case 0x02: virtualMachine.processor.registers.D.value = value
			case 0x03: virtualMachine.processor.registers.E.value = value
			case 0x04: virtualMachine.processor.registers.H.value = value
			case 0x05: virtualMachine.processor.registers.L.value = value
			case 0x07: virtualMachine.processor.registers.A.value = value
			default: break
		}
	}

	static func applyRotateShiftOperation(_ y: UInt8, value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		switch y {
			case 0x00: return rotateLeftCircular(value, using: virtualMachine)
			case 0x01: return rotateRightCircular(value, using: virtualMachine)
			case 0x02: return rotateLeftThroughCarry(value, using: virtualMachine)
			case 0x03: return rotateRightThroughCarry(value, using: virtualMachine)
			case 0x04: return shiftLeftArithmetic(value, using: virtualMachine)
			case 0x05: return shiftRightArithmetic(value, using: virtualMachine)
			case 0x06: return shiftLeftLogicalOne(value, using: virtualMachine)
			case 0x07: return shiftRightLogical(value, using: virtualMachine)
			default: return value
		}
	}

	static func applyBitTest(
		bit: UInt8,
		value: UInt8,
		using virtualMachine: any Z80CompatibleVirtualMachine,
		undocumentedSource: UInt8? = nil
	) {
		let isSet = (value & UInt8(1 << bit)) != 0
		let carry = virtualMachine.processor.registers.F[.carry]
		let undocumentedBits = undocumentedSource ?? value

		virtualMachine.processor.registers.F[.sign] = bit == 7 && isSet
		virtualMachine.processor.registers.F[.zero] = !isSet
		virtualMachine.processor.registers.F[.bit5] = (undocumentedBits & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = true
		virtualMachine.processor.registers.F[.bit3] = (undocumentedBits & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = !isSet
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = carry
	}

	static func applyReset(bit: UInt8, value: UInt8) -> UInt8 {
		value & ~UInt8(1 << bit)
	}

	static func applySet(bit: UInt8, value: UInt8) -> UInt8 {
		value | UInt8(1 << bit)
	}

	private static func rotateLeftCircular(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x80) != 0
		let result = (value &<< 1) | (carryOut ? 0x01 : 0x00)
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func rotateRightCircular(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x01) != 0
		let result = (value &>> 1) | (carryOut ? 0x80 : 0x00)
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func rotateLeftThroughCarry(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryIn = virtualMachine.processor.registers.F[.carry]
		let carryOut = (value & 0x80) != 0
		let result = (value &<< 1) | (carryIn ? 0x01 : 0x00)
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func rotateRightThroughCarry(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryIn = virtualMachine.processor.registers.F[.carry]
		let carryOut = (value & 0x01) != 0
		let result = (value &>> 1) | (carryIn ? 0x80 : 0x00)
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func shiftLeftArithmetic(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x80) != 0
		let result = value &<< 1
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func shiftRightArithmetic(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x01) != 0
		let result = (value &>> 1) | (value & 0x80)
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func shiftLeftLogicalOne(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x80) != 0
		let result = (value &<< 1) | 0x01
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func shiftRightLogical(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let carryOut = (value & 0x01) != 0
		let result = value &>> 1
		updateRotateShiftFlags(result: result, carry: carryOut, using: virtualMachine)
		return result
	}

	private static func updateRotateShiftFlags(result: UInt8, carry: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = false
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = result.nonzeroBitCount.isMultiple(of: 2)
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = carry
	}
}
