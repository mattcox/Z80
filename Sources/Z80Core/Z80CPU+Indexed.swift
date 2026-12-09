//
//  Z80CPU+Indexed.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

// The `DD` (IX) and `FD` (IY) instructions, which share one implementation.
//
// The prefix makes the next opcode use IX or IY where it would use HL,
// IXH/IXL (or IYH/IYL) for H and L, and `(IX+d)` for `(HL)`. An opcode that
// uses none of them runs as if unprefixed: the prefix just cost 4 T-states
// and a refresh. Both the prefix and the opcode are M1 cycles, so when
// these run `pc:4 pc+1:4` has already happened.
//

extension Z80CPU {
/// Which index register a `DD` or `FD` prefix selected.
///
	@usableFromInline
	enum IndexRegister {
/// The `DD` prefix.
///
		case ix

/// The `FD` prefix.
///
		case iy
	}

/// The value of IX or IY.
///
/// - Parameters:
///   - register: IX or IY.
///
/// - Returns: Its value.
///
	@inlinable
	func index(_ register: IndexRegister) -> UInt16 {
		register == .ix ? ix : iy
	}

/// Sets IX or IY.
///
/// - Parameters:
///   - register: IX or IY.
///   - value: The new value.
///
	@inlinable
	mutating func setIndex(_ register: IndexRegister, _ value: UInt16) {
		if register == .ix {
			ix = value
		}
		else {
			iy = value
		}
	}

/// A register field with H and L meaning the index register's halves.
///
/// - Parameters:
///   - code: The register field, 0 to 7 but not 6.
///   - register: IX or IY.
///
/// - Returns: The register's value.
///
	@inlinable
	func indexedRegister(_ code: UInt8, _ register: IndexRegister) -> UInt8 {
		switch code {
			case 4: return UInt8(truncatingIfNeeded: index(register) >> 8)
			case 5: return UInt8(truncatingIfNeeded: index(register))
			default: return self.register(code)
		}
	}

/// Sets a register field, with H and L meaning the index register's halves.
///
/// - Parameters:
///   - code: The register field, 0 to 7 but not 6.
///   - register: IX or IY.
///   - value: The new value.
///
	@inlinable
	mutating func setIndexedRegister(_ code: UInt8, _ register: IndexRegister, _ value: UInt8) {
		switch code {
			case 4: setIndex(register, UInt16(value) << 8 | (index(register) & 0x00FF))
			case 5: setIndex(register, (index(register) & 0xFF00) | UInt16(value))
			default: setRegister(code, value)
		}
	}

/// Reads the displacement of `(IX+d)` and returns the address, which also
/// becomes MEMPTR.                                   pc+2:3 pc+2:1 x5
///
/// - Parameters:
///   - register: IX or IY.
///   - bus: What the CPU is wired to.
///
/// - Returns: The address.
///
	@inlinable
	mutating func indexedAddress<Bus: Z80Bus>(_ register: IndexRegister, _ bus: inout Bus) -> UInt16 {
		let displacement = Int8(bitPattern: readOperand(&bus))
		internalCycles(5, at: pc &- 1, &bus)
		wz = index(register) &+ UInt16(bitPattern: Int16(displacement))
		return wz
	}

/// Executes the opcode after a `DD` or `FD` prefix.
///
/// - Parameters:
///   - opcode: The opcode after the prefix.
///   - register: IX or IY.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func executeIndexed<Bus: Z80Bus>(_ opcode: UInt8, _ register: IndexRegister, _ bus: inout Bus) {
		let y = (opcode >> 3) & 7
		let z = opcode & 7

		// LD r,r': (HL) becomes (IX+d) with H and L kept as they are;
		// otherwise H and L become the index halves.
		//
		if opcode & 0xC0 == 0x40 && opcode != 0x76 {
			if z == 6 { //                                   … ii+d:3
				setRegister(y, readByte(indexedAddress(register, &bus), &bus))
			}
			else if y == 6 {
				writeByte(indexedAddress(register, &bus), self.register(z), &bus)
			}
			else {
				setIndexedRegister(y, register, indexedRegister(z, register))
			}
			return
		}
		if opcode & 0xC0 == 0x80 {
			let value = z == 6
				? readByte(indexedAddress(register, &bus), &bus)
				: indexedRegister(z, register)
			accumulatorOperation(y, value)
			return
		}

		let p = y >> 1
		switch opcode {
			case 0x09, 0x19, 0x29, 0x39: // ADD IX,rr (rr = IX for 29)   ir:1 x7
				internalCycles(7, at: ir, &bus)
				let operand = p == 2 ? index(register) : registerPair(p)
				setIndex(register, add16(index(register), operand))
			case 0x21: // LD IX,nn
				setIndex(register, readOperandWord(&bus))
			case 0x22: // LD (nn),IX
				let address = readOperandWord(&bus)
				writeWord(address, index(register), &bus)
				wz = address &+ 1
			case 0x2A: // LD IX,(nn)
				let address = readOperandWord(&bus)
				setIndex(register, readWord(address, &bus))
				wz = address &+ 1
			case 0x23: // INC IX                              ir:1 x2
				internalCycles(2, at: ir, &bus)
				setIndex(register, index(register) &+ 1)
			case 0x2B: // DEC IX
				internalCycles(2, at: ir, &bus)
				setIndex(register, index(register) &- 1)
			case 0x24, 0x2C: // INC IXH, INC IXL
				setIndexedRegister(y, register, increment(indexedRegister(y, register)))
			case 0x25, 0x2D: // DEC IXH, DEC IXL
				setIndexedRegister(y, register, decrement(indexedRegister(y, register)))
			case 0x26, 0x2E: // LD IXH,n / LD IXL,n
				setIndexedRegister(y, register, readOperand(&bus))
			case 0x34: // INC (IX+d)                          … ii+d:3 ii+d:1 ii+d:3
				let address = indexedAddress(register, &bus)
				let value = readByte(address, &bus)
				internalCycles(1, at: address, &bus)
				writeByte(address, increment(value), &bus)
			case 0x35: // DEC (IX+d)
				let address = indexedAddress(register, &bus)
				let value = readByte(address, &bus)
				internalCycles(1, at: address, &bus)
				writeByte(address, decrement(value), &bus)
			case 0x36: // LD (IX+d),n                         pc+2:3 pc+3:3 pc+3:1 x2 ii+d:3
				let displacement = Int8(bitPattern: readOperand(&bus))
				let value = readOperand(&bus)
				internalCycles(2, at: pc &- 1, &bus)
				wz = index(register) &+ UInt16(bitPattern: Int16(displacement))
				writeByte(wz, value, &bus)
			case 0xE1: // POP IX
				setIndex(register, pop(&bus))
			case 0xE3: // EX (SP),IX
				setIndex(register, exchangeWithStack(index(register), &bus))
			case 0xE5: // PUSH IX                             ir:1 sp-1:3 sp-2:3
				internalCycles(1, at: ir, &bus)
				push(index(register), &bus)
			case 0xE9: // JP (IX)
				pc = index(register)
			case 0xF9: // LD SP,IX                            ir:1 x2
				internalCycles(2, at: ir, &bus)
				sp = index(register)
			case 0xCB:
				executeIndexedBitInstruction(register, &bus)
			default:
				// Doesn't use HL, H or L (including another prefix, which
				// takes over from this one): runs unprefixed.
				//
				execute(opcode, &bus)
		}
	}

/// `DD CB d op` / `FD CB d op`: bit instructions on `(IX+d)`. The
/// displacement comes before the opcode, and neither is an M1 cycle.
/// Rotates, `RES` and `SET` also copy their result into the register `z`
/// names, unless it is 6.             pc+2:3 pc+3:3 pc+3:1 x2 ii+d:3 ii+d:1 [ii+d:3]
///
/// - Parameters:
///   - register: IX or IY.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func executeIndexedBitInstruction<Bus: Z80Bus>(_ register: IndexRegister, _ bus: inout Bus) {
		let displacement = Int8(bitPattern: readOperand(&bus))
		let opcode = readOperand(&bus)
		internalCycles(2, at: pc &- 1, &bus)
		let address = index(register) &+ UInt16(bitPattern: Int16(displacement))
		wz = address

		let value = readByte(address, &bus)
		internalCycles(1, at: address, &bus)
		if opcode >> 6 == 1 {
			testBit((opcode >> 3) & 7, value, undocumentedSource: UInt8(truncatingIfNeeded: address >> 8))
		}
		else {
			let result = bitOperation(opcode, value)
			writeByte(address, result, &bus)
			let z = opcode & 7
			if z != 6 {
				setRegister(z, result)
			}
		}
	}
}
