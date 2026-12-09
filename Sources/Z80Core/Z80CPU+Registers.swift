//
//  Z80CPU+Registers.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

extension Z80CPU {
/// The bits of the `F` register.
///
	public enum Flag {
/// Carry, or borrow.
///
		public static let carry: UInt8 = 0x01

/// Set by subtractions, for `DAA`.
///
		public static let subtract: UInt8 = 0x02

/// Parity after logic operations, overflow after arithmetic.
///
		public static let parityOverflow: UInt8 = 0x04

/// Undocumented: usually a copy of bit 3 of a result.
///
		public static let bit3: UInt8 = 0x08

/// Carry, or borrow, out of bit 3.
///
		public static let halfCarry: UInt8 = 0x10

/// Undocumented: usually a copy of bit 5 of a result.
///
		public static let bit5: UInt8 = 0x20

/// The result was zero.
///
		public static let zero: UInt8 = 0x40

/// Bit 7 of the result.
///
		public static let sign: UInt8 = 0x80

/// Bits 3 and 5 together.
///
		public static let bits3And5: UInt8 = bit3 | bit5
	}

/// `A` and `F` as a pair.
///
	public var af: UInt16 {
		@inlinable get { UInt16(a) << 8 | UInt16(f) }
		@inlinable set { a = UInt8(truncatingIfNeeded: newValue >> 8); f = UInt8(truncatingIfNeeded: newValue) }
	}

/// `B` and `C` as a pair.
///
	public var bc: UInt16 {
		@inlinable get { UInt16(b) << 8 | UInt16(c) }
		@inlinable set { b = UInt8(truncatingIfNeeded: newValue >> 8); c = UInt8(truncatingIfNeeded: newValue) }
	}

/// `D` and `E` as a pair.
///
	public var de: UInt16 {
		@inlinable get { UInt16(d) << 8 | UInt16(e) }
		@inlinable set { d = UInt8(truncatingIfNeeded: newValue >> 8); e = UInt8(truncatingIfNeeded: newValue) }
	}

/// `H` and `L` as a pair.
///
	public var hl: UInt16 {
		@inlinable get { UInt16(h) << 8 | UInt16(l) }
		@inlinable set { h = UInt8(truncatingIfNeeded: newValue >> 8); l = UInt8(truncatingIfNeeded: newValue) }
	}

/// `I` and `R` together: the address the CPU puts on the bus during
/// refresh, and so during many internal T-states.
///
	@inlinable
	var ir: UInt16 {
		UInt16(i) << 8 | UInt16(r)
	}

/// The 8-bit register an opcode's 3-bit field names: B, C, D, E, H, L, -, A.
/// Field 6 means `(HL)`, a memory operand, which the caller handles.
///
/// - Parameters:
///   - code: The register field, 0 to 7 but not 6.
///
/// - Returns: The register's value.
///
	@inlinable
	@inline(__always)
	func register(_ code: UInt8) -> UInt8 {
		switch code {
			case 0: return b
			case 1: return c
			case 2: return d
			case 3: return e
			case 4: return h
			case 5: return l
			case 7: return a
			default: preconditionFailure("Register field 6 is the (HL) memory operand")
		}
	}

/// Sets the 8-bit register an opcode's 3-bit field names. Field 6 is
/// `(HL)`, which the caller handles.
///
/// - Parameters:
///   - code: The register field, 0 to 7 but not 6.
///   - value: The new value.
///
	@inlinable
	@inline(__always)
	mutating func setRegister(_ code: UInt8, _ value: UInt8) {
		switch code {
			case 0: b = value
			case 1: c = value
			case 2: d = value
			case 3: e = value
			case 4: h = value
			case 5: l = value
			case 7: a = value
			default: preconditionFailure("Register field 6 is the (HL) memory operand")
		}
	}

/// The register pair an opcode's 2-bit field names, for loads and
/// arithmetic: BC, DE, HL, SP.
///
/// - Parameters:
///   - code: The register pair field, 0 to 3.
///
/// - Returns: The pair's value.
///
	@inlinable
	func registerPair(_ code: UInt8) -> UInt16 {
		switch code {
			case 0: return bc
			case 1: return de
			case 2: return hl
			default: return sp
		}
	}

/// Sets the register pair an opcode's 2-bit field names: BC, DE, HL, SP.
///
/// - Parameters:
///   - code: The register pair field, 0 to 3.
///   - value: The new value.
///
	@inlinable
	mutating func setRegisterPair(_ code: UInt8, _ value: UInt16) {
		switch code {
			case 0: bc = value
			case 1: de = value
			case 2: hl = value
			default: sp = value
		}
	}

/// The register pair for `PUSH` and `POP`, where field 3 is AF, not SP.
///
/// - Parameters:
///   - code: The register pair field, 0 to 3.
///
/// - Returns: The pair's value.
///
	@inlinable
	func stackRegisterPair(_ code: UInt8) -> UInt16 {
		code == 3 ? af : registerPair(code)
	}

/// Sets the register pair for `POP`, where field 3 is AF, not SP.
///
/// - Parameters:
///   - code: The register pair field, 0 to 3.
///   - value: The new value.
///
	@inlinable
	mutating func setStackRegisterPair(_ code: UInt8, _ value: UInt16) {
		if code == 3 {
			af = value
		}
		else {
			setRegisterPair(code, value)
		}
	}

/// The condition an opcode's 3-bit field names: NZ, Z, NC, C, PO, PE, P, M.
///
/// - Parameters:
///   - code: The condition field, 0 to 7.
///
/// - Returns: Whether the condition holds.
///
	@inlinable
	@inline(__always)
	func condition(_ code: UInt8) -> Bool {
		switch code {
			case 0: return f & Flag.zero == 0
			case 1: return f & Flag.zero != 0
			case 2: return f & Flag.carry == 0
			case 3: return f & Flag.carry != 0
			case 4: return f & Flag.parityOverflow == 0
			case 5: return f & Flag.parityOverflow != 0
			case 6: return f & Flag.sign == 0
			default: return f & Flag.sign != 0
		}
	}

/// Adds one to the 7 counting bits of `R`, leaving bit 7 alone.
///
	@inlinable
	mutating func incrementRefresh() {
		r = (r & 0x80) | ((r &+ 1) & 0x7F)
	}
}
