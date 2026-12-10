//
//  Z80CPU+Instructions.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

// The unprefixed instructions. Opcodes are decoded from their bit fields,
// as in the Zilog manual: `x` is bits 7-6, `y` bits 5-3, `z` bits 2-0, and
// `p` and `q` split `y` into bits 5-4 and bit 3.
//
// Timings in the comments list each machine cycle as address:T-states,
// e.g. `pc:4 hl:3 hl:1 hl:3` for `INC (HL)`. The opcode fetch has already happened when these run.
//

extension Z80CPU {
/// Executes an unprefixed opcode that has just been fetched.
///
/// - Parameters:
///   - opcode: The opcode.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func execute<Bus: Z80Bus>(_ opcode: UInt8, _ bus: inout Bus) {
		let y = (opcode >> 3) & 7
		let z = opcode & 7

		// The middle half of the table is two regular blocks: 8-bit loads,
		// then the accumulator operations.
		//
		if opcode & 0xC0 == 0x40 {
			load(y, z, &bus)
			return
		}
		if opcode & 0xC0 == 0x80 {
			accumulatorOperation(y, z == 6 ? readByte(hl, &bus) : register(z))
			return
		}

		let p = y >> 1
		switch opcode {
			case 0x00: // NOP
				break
			case 0x01, 0x11, 0x21, 0x31: // LD rr,nn
				setRegisterPair(p, readOperandWord(&bus))
			case 0x02, 0x12: // LD (BC),A / LD (DE),A        pc:4 rr:3
				let address = p == 0 ? bc : de
				writeByte(address, a, &bus)
				wz = UInt16(a) << 8 | ((address &+ 1) & 0xFF)
			case 0x0A, 0x1A: // LD A,(BC) / LD A,(DE)        pc:4 rr:3
				let address = p == 0 ? bc : de
				a = readByte(address, &bus)
				wz = address &+ 1
			case 0x22: // LD (nn),HL                          pc:4 pc+1:3 pc+2:3 nn:3 nn+1:3
				let address = readOperandWord(&bus)
				writeWord(address, hl, &bus)
				wz = address &+ 1
			case 0x2A: // LD HL,(nn)
				let address = readOperandWord(&bus)
				hl = readWord(address, &bus)
				wz = address &+ 1
			case 0x32: // LD (nn),A                           pc:4 pc+1:3 pc+2:3 nn:3
				let address = readOperandWord(&bus)
				writeByte(address, a, &bus)
				wz = UInt16(a) << 8 | ((address &+ 1) & 0xFF)
			case 0x3A: // LD A,(nn)
				let address = readOperandWord(&bus)
				a = readByte(address, &bus)
				wz = address &+ 1
			case 0x03, 0x13, 0x23, 0x33: // INC rr          pc:4 ir:1 x2
				internalCycles(2, at: ir, &bus)
				setRegisterPair(p, registerPair(p) &+ 1)
			case 0x0B, 0x1B, 0x2B, 0x3B: // DEC rr
				internalCycles(2, at: ir, &bus)
				setRegisterPair(p, registerPair(p) &- 1)
			case 0x09, 0x19, 0x29, 0x39: // ADD HL,rr       pc:4 ir:1 x7
				internalCycles(7, at: ir, &bus)
				hl = add16(hl, registerPair(p))
			case 0x34: // INC (HL)                            pc:4 hl:3 hl:1 hl:3
				let value = readByte(hl, &bus)
				internalCycles(1, at: hl, &bus)
				writeByte(hl, increment(value), &bus)
			case 0x35: // DEC (HL)
				let value = readByte(hl, &bus)
				internalCycles(1, at: hl, &bus)
				writeByte(hl, decrement(value), &bus)
			case 0x36: // LD (HL),n                           pc:4 pc+1:3 hl:3
				let value = readOperand(&bus)
				writeByte(hl, value, &bus)
			case 0x04, 0x0C, 0x14, 0x1C, 0x24, 0x2C, 0x3C: // INC r
				setRegister(y, increment(register(y)))
			case 0x05, 0x0D, 0x15, 0x1D, 0x25, 0x2D, 0x3D: // DEC r
				setRegister(y, decrement(register(y)))
			case 0x06, 0x0E, 0x16, 0x1E, 0x26, 0x2E, 0x3E: // LD r,n
				setRegister(y, readOperand(&bus))
			case 0x07, 0x0F, 0x17, 0x1F: // RLCA, RRCA, RLA, RRA
				rotateAccumulator(y)
			case 0x27: // DAA
				decimalAdjust()
			case 0x2F: // CPL
				a = ~a
				f = (f & (Flag.carry | Flag.parityOverflow | Flag.zero | Flag.sign))
					| (a & Flag.bits3And5) | Flag.subtract | Flag.halfCarry
				nextQ = f
			case 0x37: // SCF (bits 3 and 5 from A, and from F unless Q holds it)
				f = (f & (Flag.parityOverflow | Flag.zero | Flag.sign))
					| (((q ^ f) | a) & Flag.bits3And5)
					| Flag.carry
				nextQ = f
			case 0x3F: // CCF (bits 3 and 5 as for SCF)
				f = (f & (Flag.parityOverflow | Flag.zero | Flag.sign))
					| (f & Flag.carry != 0 ? Flag.halfCarry : Flag.carry)
					| (((q ^ f) | a) & Flag.bits3And5)
				nextQ = f
			case 0x08: // EX AF,AF'
				(af, afAlternate) = (afAlternate, af)
			case 0x10: // DJNZ e                              pc:4 ir:1 pc+1:3 [pc+1:1 x5]
				internalCycles(1, at: ir, &bus)
				b &-= 1
				relativeJump(if: b != 0, &bus)
			case 0x18: // JR e                                pc:4 pc+1:3 pc+1:1 x5
				relativeJump(if: true, &bus)
			case 0x20, 0x28, 0x30, 0x38: // JR cc,e
				relativeJump(if: condition(y - 4), &bus)

			case 0xC0, 0xC8, 0xD0, 0xD8, 0xE0, 0xE8, 0xF0, 0xF8: // RET cc   pc:4 ir:1 [sp:3 sp+1:3]
				internalCycles(1, at: ir, &bus)
				if condition(y) {
					pc = pop(&bus)
					wz = pc
				}
			case 0xC9: // RET
				pc = pop(&bus)
				wz = pc
			case 0xC1, 0xD1, 0xE1, 0xF1: // POP rr            pc:4 sp:3 sp+1:3
				setStackRegisterPair(p, pop(&bus))
			case 0xC5, 0xD5, 0xE5, 0xF5: // PUSH rr           pc:4 ir:1 sp-1:3 sp-2:3
				internalCycles(1, at: ir, &bus)
				push(stackRegisterPair(p), &bus)
			case 0xC2, 0xCA, 0xD2, 0xDA, 0xE2, 0xEA, 0xF2, 0xFA: // JP cc,nn
				wz = readOperandWord(&bus)
				if condition(y) {
					pc = wz
				}
			case 0xC3: // JP nn
				wz = readOperandWord(&bus)
				pc = wz
			case 0xC4, 0xCC, 0xD4, 0xDC, 0xE4, 0xEC, 0xF4, 0xFC: // CALL cc,nn   pc:4 pc+1:3 pc+2:3 [pc+2:1 sp-1:3 sp-2:3]
				call(if: condition(y), &bus)
			case 0xCD: // CALL nn
				call(if: true, &bus)
			case 0xC6, 0xCE, 0xD6, 0xDE, 0xE6, 0xEE, 0xF6, 0xFE: // ALU A,n
				accumulatorOperation(y, readOperand(&bus))
			case 0xC7, 0xCF, 0xD7, 0xDF, 0xE7, 0xEF, 0xF7, 0xFF: // RST   pc:4 ir:1 sp-1:3 sp-2:3
				internalCycles(1, at: ir, &bus)
				push(pc, &bus)
				pc = UInt16(y) * 8
				wz = pc
			case 0xD3: // OUT (n),A                           pc:4 pc+1:3 io
				let low = readOperand(&bus)
				output(UInt16(a) << 8 | UInt16(low), a, &bus)
				wz = UInt16(a) << 8 | UInt16(low &+ 1)
			case 0xDB: // IN A,(n)                            pc:4 pc+1:3 io
				let port = UInt16(a) << 8 | UInt16(readOperand(&bus))
				a = input(port, &bus)
				wz = port &+ 1
			case 0xD9: // EXX
				(bc, bcAlternate) = (bcAlternate, bc)
				(de, deAlternate) = (deAlternate, de)
				(hl, hlAlternate) = (hlAlternate, hl)
			case 0xE3: // EX (SP),HL     pc:4 sp:3 sp+1:3 sp+1:1 sp+1:3 sp:3 sp:1 x2
				hl = exchangeWithStack(hl, &bus)
			case 0xE9: // JP (HL)
				pc = hl
			case 0xEB: // EX DE,HL
				(de, hl) = (hl, de)
			case 0xF3: // DI
				iff1 = false
				iff2 = false
			case 0xFB: // EI
				iff1 = true
				iff2 = true
				afterInstruction |= Self.afterEI
			case 0xF9: // LD SP,HL                            pc:4 ir:1 x2
				internalCycles(2, at: ir, &bus)
				sp = hl

			case 0xCB:
				executeBitInstruction(fetchOpcode(&bus), &bus)
			case 0xED:
				executeExtended(fetchOpcode(&bus), &bus)
			case 0xDD:
				executeIndexed(fetchOpcode(&bus), .ix, &bus)
			default: // 0xFD
				executeIndexed(fetchOpcode(&bus), .iy, &bus)
		}
	}

/// The 8-bit load block, `LD r,r'` (`0x40`-`0x7F`). `LD (HL),(HL)` is
/// `HALT`, which keeps PC on itself until an interrupt.
///
/// - Parameters:
///   - y: The destination register field.
///   - z: The source register field.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func load<Bus: Z80Bus>(_ y: UInt8, _ z: UInt8, _ bus: inout Bus) {
		if z == 6 {
			if y == 6 {
				isHalted = true
				pc &-= 1
			}
			else {
				setRegister(y, readByte(hl, &bus)) //         pc:4 hl:3
			}
		}
		else if y == 6 {
			writeByte(hl, register(z), &bus)
		}
		else {
			setRegister(y, register(z))
		}
	}

/// Takes a relative jump if `taken`. When it isn't, the displacement's
/// read cycle still takes its 3 T-states, but its value isn't needed, so
/// the bus isn't asked for it.
///
/// - Parameters:
///   - taken: Whether the condition holds.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func relativeJump<Bus: Z80Bus>(if taken: Bool, _ bus: inout Bus) {
		guard taken else {
			cycles &+= bus.memoryWaitStates(pc, at: cycles) &+ 3
			pc &+= 1
			return
		}
		let displacement = Int8(bitPattern: readOperand(&bus))
		internalCycles(5, at: pc &- 1, &bus)
		pc = pc &+ UInt16(bitPattern: Int16(displacement))
		wz = pc
	}

/// Reads a call's address and calls it if `taken`. MEMPTR is the address
/// either way.
///
/// - Parameters:
///   - taken: Whether the condition holds.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func call<Bus: Z80Bus>(if taken: Bool, _ bus: inout Bus) {
		wz = readOperandWord(&bus)
		if taken {
			internalCycles(1, at: pc &- 1, &bus)
			push(pc, &bus)
			pc = wz
		}
	}

/// `EX (SP),rr`: swaps a register pair with the word at the top of the
/// stack and returns the old stack word.
///
/// - Parameters:
///   - value: The register pair's value.
///   - bus: What the CPU is wired to.
///
/// - Returns: The word that was on the stack.
///
	@inlinable
	mutating func exchangeWithStack<Bus: Z80Bus>(_ value: UInt16, _ bus: inout Bus) -> UInt16 {
		let low = readByte(sp, &bus)
		let high = readByte(sp &+ 1, &bus)
		internalCycles(1, at: sp &+ 1, &bus)
		writeByte(sp &+ 1, UInt8(truncatingIfNeeded: value >> 8), &bus)
		writeByte(sp, UInt8(truncatingIfNeeded: value), &bus)
		internalCycles(2, at: sp, &bus)
		wz = UInt16(high) << 8 | UInt16(low)
		return wz
	}
}
