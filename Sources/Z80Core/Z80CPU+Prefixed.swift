//
//  Z80CPU+Prefixed.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

// The `CB` (bit) and `ED` (extended) instructions. Both prefixes are M1
// cycles of their own, so the opcode after them has also been fetched with
// an M1 cycle by the time these run: `pc:4 pc+1:4`.
//

extension Z80CPU {
/// Rotates, shifts, `BIT`, `RES` and `SET`. The opcode's top two bits pick
/// the operation, `y` the bit or rotate, `z` the operand.
///
/// - Parameters:
///   - opcode: The opcode after `CB`.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func executeBitInstruction<Bus: Z80Bus>(_ opcode: UInt8, _ bus: inout Bus) {
		let y = (opcode >> 3) & 7
		let z = opcode & 7
		let isTest = opcode >> 6 == 1

		if z == 6 { //                                    pc:4 pc+1:4 hl:3 hl:1 [hl:3]
			let value = readByte(hl, &bus)
			internalCycles(1, at: hl, &bus)
			if isTest {
				testBit(y, value, undocumentedSource: UInt8(truncatingIfNeeded: wz >> 8))
			}
			else {
				writeByte(hl, bitOperation(opcode, value), &bus)
			}
		}
		else if isTest {
			let value = register(z)
			testBit(y, value, undocumentedSource: value)
		}
		else {
			setRegister(z, bitOperation(opcode, register(z)))
		}
	}

/// The extended instructions. Opcodes `ED` doesn't define act as an 8
/// T-state `NOP`.
///
/// - Parameters:
///   - opcode: The opcode after `ED`.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func executeExtended<Bus: Z80Bus>(_ opcode: UInt8, _ bus: inout Bus) {
		let y = (opcode >> 3) & 7
		let p = y >> 1

		switch opcode {
			case 0x40, 0x48, 0x50, 0x58, 0x60, 0x68, 0x70, 0x78: // IN r,(C)   io
				// ED 70 is IN (C): it sets the flags and stores nothing.
				//
				let value = input(bc, &bus)
				wz = bc &+ 1
				f = (f & Flag.carry) | Self.signZeroBitsParity(value)
				nextQ = f
				if y != 6 {
					setRegister(y, value)
				}
			case 0x41, 0x49, 0x51, 0x59, 0x61, 0x69, 0x71, 0x79: // OUT (C),r  io
				// ED 71 is OUT (C),0 on an NMOS Z80.
				//
				output(bc, y == 6 ? 0 : register(y), &bus)
				wz = bc &+ 1
			case 0x42, 0x52, 0x62, 0x72: // SBC HL,rr        ir:1 x7
				internalCycles(7, at: ir, &bus)
				hl = subtractWithCarry16(hl, registerPair(p))
			case 0x4A, 0x5A, 0x6A, 0x7A: // ADC HL,rr        ir:1 x7
				internalCycles(7, at: ir, &bus)
				hl = addWithCarry16(hl, registerPair(p))
			case 0x43, 0x53, 0x63, 0x73: // LD (nn),rr       pc+2:3 pc+3:3 nn:3 nn+1:3
				let address = readOperandWord(&bus)
				writeWord(address, registerPair(p), &bus)
				wz = address &+ 1
			case 0x4B, 0x5B, 0x6B, 0x7B: // LD rr,(nn)
				let address = readOperandWord(&bus)
				setRegisterPair(p, readWord(address, &bus))
				wz = address &+ 1
			case 0x44, 0x4C, 0x54, 0x5C, 0x64, 0x6C, 0x74, 0x7C: // NEG
				let value = a
				a = 0
				subtract(value, carry: 0)
			case 0x4D: // RETI                               sp:3 sp+1:3
				iff1 = iff2
				pc = pop(&bus)
				wz = pc
				bus.didReturnFromInterrupt(at: cycles)
			case 0x45, 0x55, 0x5D, 0x65, 0x6D, 0x75, 0x7D: // RETN
				iff1 = iff2
				pc = pop(&bus)
				wz = pc
			case 0x46, 0x4E, 0x66, 0x6E: // IM 0 (4E and 6E are undocumented)
				interruptMode = 0
			case 0x56, 0x76: // IM 1
				interruptMode = 1
			case 0x5E, 0x7E: // IM 2
				interruptMode = 2
			case 0x47: // LD I,A                             ir:1
				internalCycles(1, at: ir, &bus)
				i = a
			case 0x4F: // LD R,A
				internalCycles(1, at: ir, &bus)
				r = a
			case 0x57: // LD A,I
				internalCycles(1, at: ir, &bus)
				a = i
				f = (f & Flag.carry) | Self.signZeroBits(a) | (iff2 ? Flag.parityOverflow : 0)
				nextQ = f
				afterInstruction |= Self.afterIFF2Read
			case 0x5F: // LD A,R
				internalCycles(1, at: ir, &bus)
				a = r
				f = (f & Flag.carry) | Self.signZeroBits(a) | (iff2 ? Flag.parityOverflow : 0)
				nextQ = f
				afterInstruction |= Self.afterIFF2Read
			case 0x67, 0x6F: // RRD, RLD                     hl:3 hl:1 x4 hl:3
				rotateDigits(left: opcode == 0x6F, &bus)
			case 0xA0, 0xA8, 0xB0, 0xB8: // LDI, LDD, LDIR, LDDR
				blockLoad(increment: y & 1 == 0, repeats: y >= 6, &bus)
			case 0xA1, 0xA9, 0xB1, 0xB9: // CPI, CPD, CPIR, CPDR
				blockCompare(increment: y & 1 == 0, repeats: y >= 6, &bus)
			case 0xA2, 0xAA, 0xB2, 0xBA: // INI, IND, INIR, INDR
				blockInput(increment: y & 1 == 0, repeats: y >= 6, &bus)
			case 0xA3, 0xAB, 0xB3, 0xBB: // OUTI, OUTD, OTIR, OTDR
				blockOutput(increment: y & 1 == 0, repeats: y >= 6, &bus)
			default:
				break
		}
	}

/// `RLD` and `RRD`: rotate the three nibbles of A's low half and `(HL)`.
///
/// - Parameters:
///   - left: `RLD` if true, `RRD` if false.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func rotateDigits<Bus: Z80Bus>(left: Bool, _ bus: inout Bus) {
		let value = readByte(hl, &bus)
		internalCycles(4, at: hl, &bus)
		if left {
			writeByte(hl, value << 4 | (a & 0x0F), &bus)
			a = (a & 0xF0) | (value >> 4)
		}
		else {
			writeByte(hl, a << 4 | (value >> 4), &bus)
			a = (a & 0xF0) | (value & 0x0F)
		}
		f = (f & Flag.carry) | Self.signZeroBitsParity(a)
		nextQ = f
		wz = hl &+ 1
	}

/// `LDI`/`LDD`, and their repeating forms.      hl:3 de:3 de:1 x2 [de:1 x5]
///
/// - Parameters:
///   - increment: Whether HL (and DE) count up rather than down.
///   - repeats: Whether this is the repeating form.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func blockLoad<Bus: Z80Bus>(increment: Bool, repeats: Bool, _ bus: inout Bus) {
		let step: UInt16 = increment ? 1 : 0xFFFF
		let value = readByte(hl, &bus)
		let destination = de
		writeByte(destination, value, &bus)
		internalCycles(2, at: destination, &bus)
		bc &-= 1
		hl &+= step
		de &+= step

		let undocumented = value &+ a
		f = (f & (Flag.sign | Flag.zero | Flag.carry))
			| (bc != 0 ? Flag.parityOverflow : 0)
			| (undocumented & Flag.bit3)
			| ((undocumented & 0x02) << 4)
		nextQ = f

		if repeats && bc != 0 {
			internalCycles(5, at: destination, &bus)
			repeatBlockInstruction()
			wz = pc &+ 1
		}
	}

/// `CPI`/`CPD`, and their repeating forms.      hl:3 hl:1 x5 [hl:1 x5]
///
/// - Parameters:
///   - increment: Whether HL counts up rather than down.
///   - repeats: Whether this is the repeating form.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func blockCompare<Bus: Z80Bus>(increment: Bool, repeats: Bool, _ bus: inout Bus) {
		let step: UInt16 = increment ? 1 : 0xFFFF
		let address = hl
		let value = readByte(address, &bus)
		internalCycles(5, at: address, &bus)
		let result = a &- value
		let halfCarry = (a ^ value ^ result) & Flag.halfCarry
		bc &-= 1
		hl &+= step
		wz &+= step

		let undocumented = result &- (halfCarry != 0 ? 1 : 0)
		f = (f & Flag.carry)
			| Flag.subtract
			| halfCarry
			| (bc != 0 ? Flag.parityOverflow : 0)
			| (result == 0 ? Flag.zero : 0)
			| (result & Flag.sign)
			| (undocumented & Flag.bit3)
			| ((undocumented & 0x02) << 4)
		nextQ = f

		if repeats && bc != 0 && result != 0 {
			internalCycles(5, at: address, &bus)
			repeatBlockInstruction()
			wz = pc &+ 1
		}
	}

/// `INI`/`IND`, and their repeating forms.      ir:1 io hl:3 [hl:1 x5]
///
/// - Parameters:
///   - increment: Whether HL counts up rather than down.
///   - repeats: Whether this is the repeating form.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func blockInput<Bus: Z80Bus>(increment: Bool, repeats: Bool, _ bus: inout Bus) {
		let step: UInt16 = increment ? 1 : 0xFFFF
		internalCycles(1, at: ir, &bus)
		let value = input(bc, &bus)
		let address = hl
		writeByte(address, value, &bus)
		wz = bc &+ step
		b &-= 1
		hl &+= step

		let sum = Int(value) + Int(c &+ UInt8(truncatingIfNeeded: step))
		setBlockInputOutputFlags(value, sum)
		if repeats && b != 0 {
			internalCycles(5, at: address, &bus)
			repeatBlockInstruction()
			adjustRepeatingInputOutputFlags(value)
		}
	}

/// `OUTI`/`OUTD`, and their repeating forms.    ir:1 hl:3 io [bc:1 x5]
///
/// - Parameters:
///   - increment: Whether HL counts up rather than down.
///   - repeats: Whether this is the repeating form.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func blockOutput<Bus: Z80Bus>(increment: Bool, repeats: Bool, _ bus: inout Bus) {
		let step: UInt16 = increment ? 1 : 0xFFFF
		internalCycles(1, at: ir, &bus)
		let value = readByte(hl, &bus)
		b &-= 1
		wz = bc &+ step
		output(bc, value, &bus)
		hl &+= step

		let sum = Int(value) + Int(l)
		setBlockInputOutputFlags(value, sum)
		if repeats && b != 0 {
			internalCycles(5, at: bc, &bus)
			repeatBlockInstruction()
			adjustRepeatingInputOutputFlags(value)
		}
	}

/// The flags of the block I/O instructions, which depend on the byte moved
/// and on a sum the CPU forms from it.
///
/// - Parameters:
///   - value: The byte moved.
///   - sum: For input, the byte plus C stepped by one in the block's
///   direction. For output, the byte plus L once HL has moved.
///
	@inlinable
	mutating func setBlockInputOutputFlags(_ value: UInt8, _ sum: Int) {
		f = Self.signZeroBits(b)
			| (value & 0x80 != 0 ? Flag.subtract : 0)
			| (sum > 0xFF ? Flag.halfCarry | Flag.carry : 0)
			| Self.parity(UInt8(truncatingIfNeeded: sum) & 0x07 ^ b)
		nextQ = f
	}

/// Rewinds PC to run a repeating block instruction again.
///
/// While it repeats, the CPU computes PC - 2 + 1 for the next fetch, and
/// that leaks into bits 3 and 5, which come from bits 11 and 13 of PC.
///
	@inlinable
	mutating func repeatBlockInstruction() {
		pc &-= 2
		f = (f & ~Flag.bits3And5) | (UInt8(truncatingIfNeeded: pc >> 8) & Flag.bits3And5)
		nextQ = f
	}

/// The extra flag changes of `INIR`, `INDR`, `OTIR` and `OTDR` when they
/// repeat: the same address arithmetic also changes H and P/V, depending on
/// B, the carry and the byte moved.
///
/// - Parameters:
///   - value: The byte moved.
///
	@inlinable
	mutating func adjustRepeatingInputOutputFlags(_ value: UInt8) {
		var adjusted = f
		if f & Flag.carry != 0 {
			adjusted &= ~Flag.halfCarry
			let counted = value & 0x80 != 0 ? b &- 1 : b &+ 1
			adjusted ^= (Self.parity(counted & 0x07) ^ Flag.parityOverflow) & Flag.parityOverflow
			if value & 0x80 != 0 ? b & 0x0F == 0x00 : b & 0x0F == 0x0F {
				adjusted |= Flag.halfCarry
			}
		}
		else {
			adjusted ^= (Self.parity(b & 0x07) ^ Flag.parityOverflow) & Flag.parityOverflow
		}
		f = adjusted
		nextQ = f
	}
}
