//
//  Z80CPU+ALU.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

// Arithmetic, logic, rotates and their flags. Bits 3 and 5 of F, which the
// documentation calls unused, are copies of bits 3 and 5 of the result
// unless noted.
//

extension Z80CPU {
/// Sign, zero and bits 5 and 3 for a result.
///
/// - Parameters:
///   - value: The result.
///
/// - Returns: The flag bits.
///
	@inlinable
	static func signZeroBits(_ value: UInt8) -> UInt8 {
		(value & (Flag.sign | Flag.bits3And5)) | (value == 0 ? Flag.zero : 0)
	}

/// The parity/overflow flag set for an even number of 1 bits.
///
/// - Parameters:
///   - value: The result.
///
/// - Returns: P/V if the parity is even, otherwise 0.
///
	@inlinable
	static func parity(_ value: UInt8) -> UInt8 {
		value.nonzeroBitCount & 1 == 0 ? Flag.parityOverflow : 0
	}

/// Sign, zero, bits 5 and 3, and parity for a result.
///
/// - Parameters:
///   - value: The result.
///
/// - Returns: The flag bits.
///
	@inlinable
	static func signZeroBitsParity(_ value: UInt8) -> UInt8 {
		signZeroBits(value) | parity(value)
	}

/// The eight accumulator operations an opcode's 3-bit field names:
/// ADD, ADC, SUB, SBC, AND, XOR, OR, CP.
///
/// - Parameters:
///   - operation: The operation field, 0 to 7.
///   - value: The operand.
///
	@inlinable
	mutating func accumulatorOperation(_ operation: UInt8, _ value: UInt8) {
		switch operation {
			case 0: add(value, carry: 0)
			case 1: add(value, carry: f & Flag.carry)
			case 2: subtract(value, carry: 0)
			case 3: subtract(value, carry: f & Flag.carry)
			case 4:
				a &= value
				f = Self.signZeroBitsParity(a) | Flag.halfCarry
				nextQ = f
			case 5:
				a ^= value
				f = Self.signZeroBitsParity(a)
				nextQ = f
			case 6:
				a |= value
				f = Self.signZeroBitsParity(a)
				nextQ = f
			default:
				compare(value)
		}
	}

/// `ADD` and `ADC`: adds `value` and `carry` to `A`, setting flags.
///
/// - Parameters:
///   - value: The operand.
///   - carry: The carry in, 0 or 1.
///
	@inlinable
	mutating func add(_ value: UInt8, carry: UInt8) {
		let sum = UInt16(a) &+ UInt16(value) &+ UInt16(carry)
		let result = UInt8(truncatingIfNeeded: sum)
		f = Self.signZeroBits(result)
			| (sum > 0xFF ? Flag.carry : 0)
			| ((a ^ value ^ result) & Flag.halfCarry)
			| (((a ^ ~value) & (a ^ result) & 0x80) >> 5)
		nextQ = f
		a = result
	}

/// `SUB` and `SBC`: subtracts `value` and `carry` from `A`, setting flags.
///
/// - Parameters:
///   - value: The operand.
///   - carry: The borrow in, 0 or 1.
///
	@inlinable
	mutating func subtract(_ value: UInt8, carry: UInt8) {
		a = difference(value, carry: carry)
	}

/// `A - value - carry`, setting flags, without storing the result.
///
/// - Parameters:
///   - value: The operand.
///   - carry: The borrow in, 0 or 1.
///
/// - Returns: The difference.
///
	@inlinable
	mutating func difference(_ value: UInt8, carry: UInt8) -> UInt8 {
		let difference = Int(a) - Int(value) - Int(carry)
		let result = UInt8(truncatingIfNeeded: difference)
		f = Self.signZeroBits(result)
			| Flag.subtract
			| (difference < 0 ? Flag.carry : 0)
			| ((a ^ value ^ result) & Flag.halfCarry)
			| (((a ^ value) & (a ^ result) & 0x80) >> 5)
		nextQ = f
		return result
	}

/// `CP`: a subtraction whose bits 3 and 5 come from the operand, not the
/// result.
///
/// - Parameters:
///   - value: The operand.
///
	@inlinable
	mutating func compare(_ value: UInt8) {
		_ = difference(value, carry: 0)
		f = (f & ~Flag.bits3And5) | (value & Flag.bits3And5)
		nextQ = f
	}

/// `INC r`: adds 1, setting every flag but carry.
///
/// - Parameters:
///   - value: The operand.
///
/// - Returns: The result.
///
	@inlinable
	mutating func increment(_ value: UInt8) -> UInt8 {
		let result = value &+ 1
		f = (f & Flag.carry)
			| Self.signZeroBits(result)
			| (result == 0x80 ? Flag.parityOverflow : 0)
			| (result & 0x0F == 0 ? Flag.halfCarry : 0)
		nextQ = f
		return result
	}

/// `DEC r`: subtracts 1, setting every flag but carry.
///
/// - Parameters:
///   - value: The operand.
///
/// - Returns: The result.
///
	@inlinable
	mutating func decrement(_ value: UInt8) -> UInt8 {
		let result = value &- 1
		f = (f & Flag.carry)
			| Flag.subtract
			| Self.signZeroBits(result)
			| (value == 0x80 ? Flag.parityOverflow : 0)
			| (value & 0x0F == 0 ? Flag.halfCarry : 0)
		nextQ = f
		return result
	}

/// `DAA`: corrects `A` to binary-coded decimal after an addition or
/// subtraction, using the H, N and C flags it left.
///
	@inlinable
	mutating func decimalAdjust() {
		var correction: UInt8 = 0
		var carry = f & Flag.carry
		if f & Flag.halfCarry != 0 || a & 0x0F > 9 {
			correction = 0x06
		}
		if carry != 0 || a > 0x99 {
			correction |= 0x60
		}
		if a > 0x99 {
			carry = Flag.carry
		}
		if f & Flag.subtract != 0 {
			subtract(correction, carry: 0)
		}
		else {
			add(correction, carry: 0)
		}
		f = (f & ~(Flag.carry | Flag.parityOverflow)) | carry | Self.parity(a)
		nextQ = f
	}

/// `ADD HL,rr` (and `ADD IX,rr`): only H, C and bits 3 and 5 change.
///
/// - Parameters:
///   - left: HL, IX or IY.
///   - right: The register pair to add.
///
/// - Returns: The sum.
///
	@inlinable
	mutating func add16(_ left: UInt16, _ right: UInt16) -> UInt16 {
		let sum = UInt32(left) &+ UInt32(right)
		let result = UInt16(truncatingIfNeeded: sum)
		f = (f & (Flag.sign | Flag.zero | Flag.parityOverflow))
			| (UInt8(truncatingIfNeeded: result >> 8) & Flag.bits3And5)
			| (sum > 0xFFFF ? Flag.carry : 0)
			| (UInt8(truncatingIfNeeded: (left ^ right ^ result) >> 8) & Flag.halfCarry)
		nextQ = f
		wz = left &+ 1
		return result
	}

/// `ADC HL,rr`: unlike `ADD HL,rr`, sets every flag.
///
/// - Parameters:
///   - left: HL.
///   - right: The register pair to add.
///
/// - Returns: The sum.
///
	@inlinable
	mutating func addWithCarry16(_ left: UInt16, _ right: UInt16) -> UInt16 {
		let sum = UInt32(left) &+ UInt32(right) &+ UInt32(f & Flag.carry)
		let result = UInt16(truncatingIfNeeded: sum)
		let high = UInt8(truncatingIfNeeded: result >> 8)
		f = (high & (Flag.sign | Flag.bits3And5))
			| (result == 0 ? Flag.zero : 0)
			| (sum > 0xFFFF ? Flag.carry : 0)
			| (UInt8(truncatingIfNeeded: (left ^ right ^ result) >> 8) & Flag.halfCarry)
			| UInt8(truncatingIfNeeded: ((left ^ ~right) & (left ^ result) & 0x8000) >> 13)
		nextQ = f
		wz = left &+ 1
		return result
	}

/// `SBC HL,rr`.
///
/// - Parameters:
///   - left: HL.
///   - right: The register pair to subtract.
///
/// - Returns: The difference.
///
	@inlinable
	mutating func subtractWithCarry16(_ left: UInt16, _ right: UInt16) -> UInt16 {
		let difference = Int(left) - Int(right) - Int(f & Flag.carry)
		let result = UInt16(truncatingIfNeeded: difference)
		let high = UInt8(truncatingIfNeeded: result >> 8)
		f = (high & (Flag.sign | Flag.bits3And5))
			| Flag.subtract
			| (result == 0 ? Flag.zero : 0)
			| (difference < 0 ? Flag.carry : 0)
			| (UInt8(truncatingIfNeeded: (left ^ right ^ result) >> 8) & Flag.halfCarry)
			| UInt8(truncatingIfNeeded: ((left ^ right) & (left ^ result) & 0x8000) >> 13)
		nextQ = f
		wz = left &+ 1
		return result
	}

/// The eight `CB` rotates and shifts an opcode's 3-bit field names:
/// RLC, RRC, RL, RR, SLA, SRA, SLL (undocumented), SRL. Sets all flags.
///
/// - Parameters:
///   - operation: The operation field, 0 to 7.
///   - value: The operand.
///
/// - Returns: The result.
///
	@inlinable
	mutating func rotateOrShift(_ operation: UInt8, _ value: UInt8) -> UInt8 {
		let result: UInt8
		let carry: UInt8
		switch operation {
			case 0:
				carry = value >> 7
				result = value << 1 | carry
			case 1:
				carry = value & 0x01
				result = value >> 1 | carry << 7
			case 2:
				carry = value >> 7
				result = value << 1 | (f & Flag.carry)
			case 3:
				carry = value & 0x01
				result = value >> 1 | (f & Flag.carry) << 7
			case 4:
				carry = value >> 7
				result = value << 1
			case 5:
				carry = value & 0x01
				result = value >> 1 | (value & 0x80)
			case 6:
				carry = value >> 7
				result = value << 1 | 0x01
			default:
				carry = value & 0x01
				result = value >> 1
		}
		f = Self.signZeroBitsParity(result) | carry
		nextQ = f
		return result
	}

/// `RLCA`, `RRCA`, `RLA`, `RRA`: like the `CB` rotates on A, but S, Z and
/// P/V are left alone.
///
/// - Parameters:
///   - operation: The operation field, 0 to 3.
///
	@inlinable
	mutating func rotateAccumulator(_ operation: UInt8) {
		let preserved = f & (Flag.sign | Flag.zero | Flag.parityOverflow)
		a = rotateOrShift(operation, a)
		f = preserved | (f & Flag.carry) | (a & Flag.bits3And5)
		nextQ = f
	}

/// `BIT n,value`. Bits 3 and 5 come from `undocumentedSource`: the value
/// itself for registers, the high byte of MEMPTR for memory operands.
///
/// - Parameters:
///   - bit: The bit, 0 to 7.
///   - value: The operand.
///   - undocumentedSource: Where bits 3 and 5 come from.
///
	@inlinable
	mutating func testBit(_ bit: UInt8, _ value: UInt8, undocumentedSource: UInt8) {
		let isSet = value & (1 << bit) != 0
		f = (f & Flag.carry)
			| Flag.halfCarry
			| (undocumentedSource & Flag.bits3And5)
			| (isSet ? 0 : Flag.zero | Flag.parityOverflow)
			| (bit == 7 && isSet ? Flag.sign : 0)
		nextQ = f
	}

/// The `CB` operations an opcode's top two bits name, applied to a value:
/// rotate/shift (0), reset (2) or set (3). `BIT` (1) is handled apart
/// because it writes nothing back.
///
/// - Parameters:
///   - opcode: The `CB` opcode.
///   - value: The operand.
///
/// - Returns: The result.
///
	@inlinable
	mutating func bitOperation(_ opcode: UInt8, _ value: UInt8) -> UInt8 {
		let field = (opcode >> 3) & 7
		switch opcode >> 6 {
			case 0: return rotateOrShift(field, value)
			case 2: return value & ~(1 << field)
			default: return value | (1 << field)
		}
	}
}
