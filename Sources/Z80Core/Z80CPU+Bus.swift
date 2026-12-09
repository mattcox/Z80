//
//  Z80CPU+Bus.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

// Every machine cycle goes through these, so each instruction reads as its
// sequence of bus cycles, and the T-state count is right by construction.
//

extension Z80CPU {
/// An M1 cycle: reads the opcode at PC and counts a refresh. 4 T-states.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
/// - Returns: The opcode byte.
///
	@inlinable
	mutating func fetchOpcode<Bus: Z80Bus>(_ bus: inout Bus) -> UInt8 {
		cycles &+= bus.opcodeFetchWaitStates(pc, at: cycles)
		let opcode = bus.fetchOpcode(pc, at: cycles)
		cycles &+= 4
		pc &+= 1
		incrementRefresh()
		return opcode
	}

/// A memory read cycle. 3 T-states.
///
/// - Parameters:
///   - address: The address.
///   - bus: What the CPU is wired to.
///
/// - Returns: The byte.
///
	@inlinable
	mutating func readByte<Bus: Z80Bus>(_ address: UInt16, _ bus: inout Bus) -> UInt8 {
		cycles &+= bus.memoryWaitStates(address, at: cycles)
		let value = bus.read(address, at: cycles)
		cycles &+= 3
		return value
	}

/// A memory write cycle. 3 T-states.
///
/// - Parameters:
///   - address: The address.
///   - value: The byte.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func writeByte<Bus: Z80Bus>(_ address: UInt16, _ value: UInt8, _ bus: inout Bus) {
		cycles &+= bus.memoryWaitStates(address, at: cycles)
		bus.write(address, value, at: cycles)
		cycles &+= 3
	}

/// Two read cycles, low byte first.
///
/// - Parameters:
///   - address: The address of the low byte.
///   - bus: What the CPU is wired to.
///
/// - Returns: The word.
///
	@inlinable
	mutating func readWord<Bus: Z80Bus>(_ address: UInt16, _ bus: inout Bus) -> UInt16 {
		let low = readByte(address, &bus)
		let high = readByte(address &+ 1, &bus)
		return UInt16(high) << 8 | UInt16(low)
	}

/// Two write cycles, low byte first.
///
/// - Parameters:
///   - address: The address of the low byte.
///   - value: The word.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func writeWord<Bus: Z80Bus>(_ address: UInt16, _ value: UInt16, _ bus: inout Bus) {
		writeByte(address, UInt8(truncatingIfNeeded: value), &bus)
		writeByte(address &+ 1, UInt8(truncatingIfNeeded: value >> 8), &bus)
	}

/// Reads the byte at PC and moves past it.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
/// - Returns: The byte.
///
	@inlinable
	mutating func readOperand<Bus: Z80Bus>(_ bus: inout Bus) -> UInt8 {
		let value = readByte(pc, &bus)
		pc &+= 1
		return value
	}

/// Reads the little-endian word at PC and moves past it.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
/// - Returns: The word.
///
	@inlinable
	mutating func readOperandWord<Bus: Z80Bus>(_ bus: inout Bus) -> UInt16 {
		let low = readOperand(&bus)
		let high = readOperand(&bus)
		return UInt16(high) << 8 | UInt16(low)
	}

/// `count` internal T-states with `address` on the bus. Each can be
/// delayed by the bus, as a memory cycle at that address can be: see
/// ``Z80Bus/internalWaitStates(_:at:from:)``.
///
/// - Parameters:
///   - count: The number of T-states.
///   - address: The address on the bus.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func internalCycles<Bus: Z80Bus>(_ count: Int, at address: UInt16, _ bus: inout Bus) {
		cycles &+= bus.internalWaitStates(count, at: address, from: cycles) &+ count
	}

/// Pushes a word: high byte first, at SP - 1, then the low byte.
///
/// - Parameters:
///   - value: The word.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func push<Bus: Z80Bus>(_ value: UInt16, _ bus: inout Bus) {
		sp &-= 1
		writeByte(sp, UInt8(truncatingIfNeeded: value >> 8), &bus)
		sp &-= 1
		writeByte(sp, UInt8(truncatingIfNeeded: value), &bus)
	}

/// Pops a word: low byte first.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
/// - Returns: The word.
///
	@inlinable
	mutating func pop<Bus: Z80Bus>(_ bus: inout Bus) -> UInt16 {
		let low = readByte(sp, &bus)
		sp &+= 1
		let high = readByte(sp, &bus)
		sp &+= 1
		return UInt16(high) << 8 | UInt16(low)
	}

/// An I/O read cycle. 4 T-states plus whatever the bus adds.
///
/// - Parameters:
///   - port: The full 16-bit port address.
///   - bus: What the CPU is wired to.
///
/// - Returns: The byte the port reads.
///
	@inlinable
	mutating func input<Bus: Z80Bus>(_ port: UInt16, _ bus: inout Bus) -> UInt8 {
		let start = cycles
		let waitStates = bus.ioWaitStates(port, at: start)
		let value = bus.input(port, at: start)
		cycles = start &+ 4 &+ waitStates
		return value
	}

/// An I/O write cycle. 4 T-states plus whatever the bus adds.
///
/// - Parameters:
///   - port: The full 16-bit port address.
///   - value: The byte.
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func output<Bus: Z80Bus>(_ port: UInt16, _ value: UInt8, _ bus: inout Bus) {
		let start = cycles
		let waitStates = bus.ioWaitStates(port, at: start)
		bus.output(port, value, at: start)
		cycles = start &+ 4 &+ waitStates
	}
}
