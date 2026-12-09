//
//  CoreStepTests.swift
//  Z80Tests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
import Z80Core
@testable import Z80Disassembly

private typealias Flag = Z80CPU.Flag

// 64 KiB of RAM and a latch for each of the 65,536 ports, with no wait
// states: a bare Z80 for checking single instructions.
//
private struct StepBus: Z80Bus {
/// All 64 KiB.
///
	var memory = [UInt8](repeating: 0, count: 65_536)

/// The last value written to each port, which reads return.
///
	var ports = [UInt8](repeating: 0, count: 65_536)

	mutating func read(_ address: UInt16, at cycle: Int) -> UInt8 {
		memory[Int(address)]
	}

	mutating func write(_ address: UInt16, _ value: UInt8, at cycle: Int) {
		memory[Int(address)] = value
	}

	mutating func input(_ port: UInt16, at cycle: Int) -> UInt8 {
		ports[Int(port)]
	}

	mutating func output(_ port: UInt16, _ value: UInt8, at cycle: Int) {
		ports[Int(port)] = value
	}
}

// A ``Z80CPU`` on a ``StepBus``, with `program` at 0000h.
//
private struct StepMachine {
/// The CPU.
///
	var cpu = Z80CPU()

/// Its memory and ports.
///
	var bus = StepBus()

/// Initialize a new machine.
///
/// - Parameters:
///   - program: The bytes to put at 0000h.
///
	init(program: [UInt8]) {
		bus.memory.replaceSubrange(0..<program.count, with: program)
	}

/// Runs one instruction, or accepts an interrupt, and returns its T-states.
///
/// - Returns: The T-states it took.
///
	mutating func step() -> Int {
		cpu.step(&bus)
	}

/// Puts `bytes` at the PC and runs them as one instruction.
///
/// - Parameters:
///   - bytes: The instruction's bytes.
///
/// - Returns: The T-states it took.
///
	mutating func execute(_ bytes: [UInt8]) -> Int {
		for (offset, byte) in bytes.enumerated() {
			bus.memory[Int(cpu.pc &+ UInt16(offset))] = byte
		}
		return step()
	}

/// Reads a byte of memory.
///
/// - Parameters:
///   - address: The address.
///
/// - Returns: The byte.
///
	func read(_ address: UInt16) -> UInt8 {
		bus.memory[Int(address)]
	}

/// Writes a byte of memory.
///
/// - Parameters:
///   - address: The address.
///   - value: The byte.
///
	mutating func write(_ address: UInt16, _ value: UInt8) {
		bus.memory[Int(address)] = value
	}

/// Reads a little-endian word of memory.
///
/// - Parameters:
///   - address: The address of the low byte.
///
/// - Returns: The word.
///
	func readWord(_ address: UInt16) -> UInt16 {
		UInt16(read(address)) | UInt16(read(address &+ 1)) << 8
	}

/// Writes a little-endian word of memory.
///
/// - Parameters:
///   - value: The word.
///   - address: The address of the low byte.
///
	mutating func writeWord(_ value: UInt16, at address: UInt16) {
		write(address, UInt8(value & 0xFF))
		write(address &+ 1, UInt8(value >> 8))
	}

/// Reads a port's latch.
///
/// - Parameters:
///   - port: The port.
///
/// - Returns: The latch.
///
	func readPort(_ port: UInt16) -> UInt8 {
		bus.ports[Int(port)]
	}

/// Sets the value a port reads.
///
/// - Parameters:
///   - port: The port.
///   - value: The value it reads.
///
	mutating func writePort(_ port: UInt16, _ value: UInt8) {
		bus.ports[Int(port)] = value
	}
}

private extension Z80CPU {
/// One flag in F, by its mask in ``Z80CPU/Flag``.
///
/// - Parameters:
///   - mask: The flag's mask.
///
/// - Returns: Whether the flag is set.
///
	subscript(flag mask: UInt8) -> Bool {
		get {
			f & mask != 0
		}
		set {
			f = newValue ? f | mask : f & ~mask
		}
	}
}

@Suite("Z80CPU instructions")
struct CoreStepTests {
	@Test("Single NOP instruction advances PC and returns cycles")
	func singleNOPInstructionAdvancesPCAndReturnsCycles() throws {
		var vm = StepMachine(program: [0x00])
		let cycles = vm.step()

		#expect(cycles == 4)
		#expect(vm.cpu.pc == 0x0001)
	}

	@Test("Refresh register increments on instruction fetch and is observable via LD A,R")
	func refreshRegisterIncrementsDuringInstructionFetch() throws {
		var vm = StepMachine(program: [
			0x00,       // NOP
			0xED, 0x5F  // LD A,R
		])

		_ = vm.step()
		let cycles = vm.step()

		#expect(cycles == 9)
		#expect(vm.cpu.r == 0x03)
		#expect(vm.cpu.a == 0x03)
	}

	@Test("Refresh register increments while halted")
	func refreshRegisterIncrementsWhileHalted() throws {
		var vm = StepMachine(program: [
			0x76 // HALT
		])

		_ = vm.step() // enter HALT
		let refreshAfterHaltOpcode = vm.cpu.r
		let haltCycles = vm.step() // HALT wait cycle

		#expect(refreshAfterHaltOpcode == 0x01)
		#expect(haltCycles == 4)
		#expect(vm.cpu.r == 0x02)
	}

	@Test("LD BC,nn writes immediate value and advances program counter")
	func ldBCImmediateWritesRegister() throws {
		var vm = StepMachine(program: [0x01, 0x34, 0x12]) // LD BC,1234h
		let cycles = vm.step()

		#expect(cycles == 10)
		#expect(vm.cpu.bc == 0x1234)
		#expect(vm.cpu.pc == 0x0003)
	}

	@Test("DJNZ with zero displacement does not jump when B reaches zero")
	func djnzZeroDisplacementDoesNotJumpWhenBReachesZero() throws {
		var vm = StepMachine(program: [0x10, 0x00]) // DJNZ +0
		vm.cpu.b = 1

		let cycles = vm.step()

		#expect(cycles == 8)
		#expect(vm.cpu.b == 0)
		#expect(vm.cpu.pc == 0x0002)
	}

	@Test("EXX swaps BC/DE/HL with alternate set")
	func exxSwapsPrimaryAndAlternateBCDEHL() throws {
		var vm = StepMachine(program: [
			0xD9, // EXX
			0xD9  // EXX
		])

		vm.cpu.bcAlternate = 0x1122
		vm.cpu.deAlternate = 0x3344
		vm.cpu.hlAlternate = 0x5566
		vm.cpu.bc = 0xA1A2
		vm.cpu.de = 0xB1B2
		vm.cpu.hl = 0xC1C2

		let firstCycles = vm.step()
		#expect(firstCycles == 4)
		#expect(vm.cpu.bc == 0x1122)
		#expect(vm.cpu.de == 0x3344)
		#expect(vm.cpu.hl == 0x5566)

		let secondCycles = vm.step()
		#expect(secondCycles == 4)
		#expect(vm.cpu.bc == 0xA1A2)
		#expect(vm.cpu.de == 0xB1B2)
		#expect(vm.cpu.hl == 0xC1C2)
	}

	@Test("Unknown ED opcode variant executes as NOP")
	func unknownEDOpcodeVariantExecutesAsNOP() throws {
		var vm = StepMachine(program: [0x00])
		let pcBefore = vm.cpu.pc
		let cycles = vm.execute([0xED, 0xFF])

		#expect(cycles == 8)
		#expect(vm.cpu.pc == pcBefore &+ 2)
	}

	@Test("LD A,R updates documented flags and preserves carry")
	func ldARUpdatesFlagsAndPreservesCarry() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.r = 0x26 // the two opcode fetches make it 0x28
		vm.cpu[flag: Flag.carry] = true
		vm.cpu.iff2 = true

		let cycles = vm.execute([0xED, 0x5F]) // LD A,R

		#expect(cycles == 9)
		#expect(vm.cpu.a == 0x28)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
		#expect(vm.cpu[flag: Flag.parityOverflow])
		#expect(vm.cpu[flag: Flag.carry])
		#expect(!vm.cpu[flag: Flag.halfCarry])
		#expect(!vm.cpu[flag: Flag.subtract])
	}

	@Test("LD A,I updates documented flags and preserves carry")
	func ldAIUpdatesFlagsAndPreservesCarry() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.i = 0x00
		vm.cpu[flag: Flag.carry] = true
		vm.cpu.iff2 = false

		let cycles = vm.execute([0xED, 0x57]) // LD A,I

		#expect(cycles == 9)
		#expect(vm.cpu.a == 0x00)
		#expect(vm.cpu[flag: Flag.zero])
		#expect(!vm.cpu[flag: Flag.parityOverflow])
		#expect(vm.cpu[flag: Flag.carry])
		#expect(!vm.cpu[flag: Flag.halfCarry])
		#expect(!vm.cpu[flag: Flag.subtract])
	}

	@Test("LD I,A matches hardware vectors (subset)")
	func ldIAHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 47.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, initialI: UInt8, initialR: UInt8, finalI: UInt8, finalR: UInt8, finalF: UInt8)] = [
			(0x2317, 0x2319, 0x11, 0xD3, 0x03, 0x18, 0x11, 0x1A, 0xD3),
			(0x75F6, 0x75F8, 0x89, 0xBF, 0x3D, 0x4F, 0x89, 0x51, 0xBF),
			(0x3E70, 0x3E72, 0x71, 0x66, 0xDD, 0x0D, 0x71, 0x0F, 0x66),
			(0x5CE5, 0x5CE7, 0x84, 0x00, 0x16, 0x27, 0x84, 0x29, 0x00)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x47) // LD I,A
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF
			vm.cpu.i = vector.initialI
			vm.cpu.r = vector.initialR

			let cycles = vm.step()

			#expect(cycles == 9, "vector \(index) cycles mismatch")
			#expect(vm.cpu.i == vector.finalI, "vector \(index) I mismatch")
			#expect(vm.cpu.r == vector.finalR, "vector \(index) R mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD R,A matches hardware vectors (subset)")
	func ldRAHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4f.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, initialI: UInt8, initialR: UInt8, finalI: UInt8, finalR: UInt8, finalF: UInt8)] = [
			(0x8256, 0x8258, 0x0B, 0xE3, 0xF7, 0x3E, 0xF7, 0x0B, 0xE3),
			(0x4417, 0x4419, 0x81, 0x84, 0xA9, 0x69, 0xA9, 0x81, 0x84),
			(0x081C, 0x081E, 0xC4, 0x7B, 0xE6, 0x7A, 0xE6, 0xC4, 0x7B),
			(0xA32A, 0xA32C, 0x15, 0x68, 0x35, 0x0B, 0x35, 0x15, 0x68)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x4F) // LD R,A
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF
			vm.cpu.i = vector.initialI
			vm.cpu.r = vector.initialR

			let cycles = vm.step()

			#expect(cycles == 9, "vector \(index) cycles mismatch")
			#expect(vm.cpu.i == vector.finalI, "vector \(index) I mismatch")
			#expect(vm.cpu.r == vector.finalR, "vector \(index) R mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 0 matches hardware vectors (subset)")
	func im0MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 46.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0xF898, 0xF89A, 0x2E, 0, 0x2E, 0),
			(0x6C64, 0x6C66, 0xBA, 2, 0xBA, 0),
			(0x95EA, 0x95EC, 0xA4, 0, 0xA4, 0),
			(0x3E07, 0x3E09, 0xE8, 1, 0xE8, 0)
		]

		func mode(_ raw: Int) -> UInt8 {
			UInt8(raw)
		}

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x46) // IM 0
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.interruptMode = mode(vector.initialIM)

			let cycles = vm.step()

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 1 matches hardware vectors (subset)")
	func im1MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 56.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0x8163, 0x8165, 0x92, 0, 0x92, 1),
			(0xD8AF, 0xD8B1, 0x2F, 2, 0x2F, 1),
			(0xDD47, 0xDD49, 0x4B, 0, 0x4B, 1),
			(0x42B3, 0x42B5, 0x39, 0, 0x39, 1)
		]

		func mode(_ raw: Int) -> UInt8 {
			UInt8(raw)
		}

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x56) // IM 1
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.interruptMode = mode(vector.initialIM)

			let cycles = vm.step()

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 2 matches hardware vectors (subset)")
	func im2MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5e.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0x046C, 0x046E, 0x2B, 2, 0x2B, 2),
			(0xF292, 0xF294, 0x8F, 2, 0x8F, 2),
			(0xE239, 0xE23B, 0xE8, 1, 0xE8, 2),
			(0xF7C7, 0xF7C9, 0x21, 2, 0x21, 2)
		]

		func mode(_ raw: Int) -> UInt8 {
			UInt8(raw)
		}

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x5E) // IM 2
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.interruptMode = mode(vector.initialIM)

			let cycles = vm.step()

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN B,(C) matches hardware vectors (subset)")
	func inBPortCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 40.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, finalF: UInt8, inputValue: UInt8, finalC: UInt8)] = [
			(0x3F78, 0x3F7A, 0xBC, 0x4381, 0x84, 0xD2, 0x81),
			(0xF54A, 0xF54C, 0x38, 0x7809, 0x0C, 0x5C, 0x09),
			(0xB139, 0xB13B, 0x68, 0xB5DA, 0xA8, 0xEF, 0xDA),
			(0x5CE3, 0x5CE5, 0x9C, 0x86BD, 0x84, 0x90, 0xBD)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x40) // IN B,(C)
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.portAddress
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.cpu.b == vector.inputValue, "vector \(index) B mismatch")
			#expect(vm.cpu.c == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUT (C),B matches hardware vectors (subset)")
	func outCPortBMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 41.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, finalF: UInt8, finalB: UInt8, finalC: UInt8)] = [
			(0x3BE3, 0x3BE5, 0x4B, 0x981C, 0x4B, 0x98, 0x1C),
			(0x4490, 0x4492, 0x52, 0x37DE, 0x52, 0x37, 0xDE),
			(0xBEA7, 0xBEA9, 0xFD, 0x863B, 0xFD, 0x86, 0x3B),
			(0x37F7, 0x37F9, 0xEF, 0x0F25, 0xEF, 0x0F, 0x25)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x41) // OUT (C),B
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.portAddress

			let cycles = vm.step()

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.finalB, "vector \(index) port write mismatch")
			#expect(vm.cpu.b == vector.finalB, "vector \(index) B mismatch")
			#expect(vm.cpu.c == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN A,(C) matches hardware vectors (subset)")
	func inAPortCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 78.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, initialA: UInt8, finalF: UInt8, inputValue: UInt8, finalC: UInt8)] = [
			(0x9A7D, 0x9A7F, 0xEC, 0x10DE, 0x8D, 0x00, 0x43, 0xDE),
			(0x95B1, 0x95B3, 0x74, 0x10FE, 0xFA, 0x88, 0x8C, 0xFE),
			(0x5147, 0x5149, 0x07, 0x8C70, 0x84, 0x81, 0xC4, 0x70),
			(0x4E99, 0x4E9B, 0x7A, 0xBB41, 0x52, 0x20, 0x31, 0x41)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x78) // IN A,(C)
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.portAddress
			vm.cpu.a = vector.initialA
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.cpu.a == vector.inputValue, "vector \(index) A mismatch")
			#expect(vm.cpu.c == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUT (C),A matches hardware vectors (subset)")
	func outCPortAMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 79.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, initialA: UInt8, finalF: UInt8, finalA: UInt8, finalC: UInt8)] = [
			(0x600B, 0x600D, 0x21, 0xB209, 0x96, 0x21, 0x96, 0x09),
			(0x5017, 0x5019, 0x74, 0x185B, 0xAB, 0x74, 0xAB, 0x5B),
			(0x9777, 0x9779, 0xE3, 0xB04A, 0x1E, 0xE3, 0x1E, 0x4A),
			(0xAA98, 0xAA9A, 0xDF, 0xEAAE, 0x01, 0xDF, 0x01, 0xAE)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x79) // OUT (C),A
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.portAddress
			vm.cpu.a = vector.initialA

			let cycles = vm.step()

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.finalA, "vector \(index) port write mismatch")
			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.c == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN register variants read BC port and update flags")
	func inRegisterVariantsReadPortAndUpdateFlags() throws {
		typealias RegisterRead = (Z80CPU) -> UInt8
		let variants: [(opcode: UInt8, read: RegisterRead)] = [
			(0x40, { $0.b }), // IN B,(C)
			(0x48, { $0.c }), // IN C,(C)
			(0x50, { $0.d }), // IN D,(C)
			(0x58, { $0.e }), // IN E,(C)
			(0x60, { $0.h }), // IN H,(C)
			(0x68, { $0.l }), // IN L,(C)
			(0x78, { $0.a })  // IN A,(C)
		]

		for (index, variant) in variants.enumerated() {
			var vm = StepMachine(program: [0x00])
			vm.cpu.b = 0x12
			vm.cpu.c = 0x34
			vm.cpu.f = 0x00
			vm.cpu[flag: Flag.carry] = true
			vm.writePort(0x1234, 0x00)

			let cycles = vm.execute([0xED, variant.opcode])

			#expect(cycles == 12, "variant \(index) cycles mismatch")
			#expect(variant.read(vm.cpu) == 0x00, "variant \(index) register mismatch")
			#expect(vm.cpu[flag: Flag.zero], "variant \(index) zero mismatch")
			#expect(vm.cpu[flag: Flag.parityOverflow], "variant \(index) parity mismatch")
			#expect(vm.cpu[flag: Flag.carry], "variant \(index) carry mismatch")
		}
	}

	@Test("IN (C) and OUT (C),r variants use BC port address")
	func inAndOutPortCVariantsUseBCAddress() throws {
		var inVM = StepMachine(program: [0x00])
		inVM.cpu.b = 0x56
		inVM.cpu.c = 0x78
		inVM.cpu.f = 0x00
		inVM.cpu[flag: Flag.carry] = true
		inVM.writePort(0x5678, 0x81)

		let inCycles = inVM.execute([0xED, 0x70]) // IN (C)

		#expect(inCycles == 12)
		#expect(inVM.cpu.b == 0x56)
		#expect(inVM.cpu.c == 0x78)
		#expect(inVM.cpu[flag: Flag.sign])
		#expect(!inVM.cpu[flag: Flag.zero])
		#expect(inVM.cpu[flag: Flag.parityOverflow])
		#expect(inVM.cpu[flag: Flag.carry])

		let outVariants: [(opcode: UInt8, expected: UInt8)] = [
			(0x41, 0x56), // OUT (C),B
			(0x49, 0x78), // OUT (C),C
			(0x51, 0x22), // OUT (C),D
			(0x59, 0x33), // OUT (C),E
			(0x61, 0x44), // OUT (C),H
			(0x69, 0x55), // OUT (C),L
			(0x79, 0x11), // OUT (C),A
			(0x71, 0x00)  // OUT (C),0
		]

		for (index, variant) in outVariants.enumerated() {
			var outVM = StepMachine(program: [0x00])
			outVM.cpu.b = 0x56
			outVM.cpu.c = 0x78
			outVM.cpu.a = 0x11
			outVM.cpu.d = 0x22
			outVM.cpu.e = 0x33
			outVM.cpu.h = 0x44
			outVM.cpu.l = 0x55
			outVM.cpu.f = 0xA5
			outVM.writePort(0x5678, 0xEE)

			let cycles = outVM.execute([0xED, variant.opcode])

			#expect(cycles == 12, "variant \(index) cycles mismatch")
			#expect(outVM.readPort(0x5678) == variant.expected, "variant \(index) output mismatch")
			#expect(outVM.cpu.f == 0xA5, "variant \(index) flags mismatch")
		}
	}

	@Test("RLCA/RRCA/RLA/RRA preserve SZPV, reset HN, and source undocumented bits from A")
	func accumulatorRotateInstructionsUpdateFlagsLikeHardware() throws {
		struct Vector {
			let opcode: UInt8
			let initialA: UInt8
			let initialF: UInt8
			let expectedA: UInt8
			let expectedCarry: Bool
		}

		let vectors: [Vector] = [
			.init(opcode: 0x07, initialA: 0x88, initialF: 0xD6, expectedA: 0x11, expectedCarry: true), // RLCA
			.init(opcode: 0x0F, initialA: 0x11, initialF: 0xD6, expectedA: 0x88, expectedCarry: true), // RRCA
			.init(opcode: 0x17, initialA: 0x90, initialF: 0xD7, expectedA: 0x21, expectedCarry: true), // RLA (carry-in set)
			.init(opcode: 0x1F, initialA: 0x01, initialF: 0xD7, expectedA: 0x80, expectedCarry: true)  // RRA (carry-in set)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [vector.opcode])
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF

			let cycles = vm.step()

			#expect(cycles == 4, "vector \(index) cycles mismatch")
			#expect(vm.cpu.a == vector.expectedA, "vector \(index) A mismatch")
			#expect(vm.cpu[flag: Flag.carry] == vector.expectedCarry, "vector \(index) carry mismatch")
			#expect(!vm.cpu[flag: Flag.halfCarry], "vector \(index) H should reset")
			#expect(!vm.cpu[flag: Flag.subtract], "vector \(index) N should reset")

			// S, Z, and P/V are preserved for these accumulator rotate instructions.
			//
			#expect(vm.cpu[flag: Flag.sign] == (vector.initialF & Flag.sign != 0), "vector \(index) S mismatch")
			#expect(vm.cpu[flag: Flag.zero] == (vector.initialF & Flag.zero != 0), "vector \(index) Z mismatch")
			#expect(
				vm.cpu[flag: Flag.parityOverflow] == (vector.initialF & Flag.parityOverflow != 0),
				"vector \(index) P/V mismatch"
			)

			#expect(vm.cpu[flag: Flag.bit5] == ((vector.expectedA & 0x20) != 0), "vector \(index) F5 mismatch")
			#expect(vm.cpu[flag: Flag.bit3] == ((vector.expectedA & 0x08) != 0), "vector \(index) F3 mismatch")
		}
	}

	@Test("SCF sets carry and sources undocumented bits from accumulator")
	func scfSetsCarryAndAccumulatorBits() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.a = 0x28
		vm.cpu[flag: Flag.halfCarry] = true
		vm.cpu[flag: Flag.subtract] = true

		let cycles = vm.execute([0x37]) // SCF

		#expect(cycles == 4)
		#expect(vm.cpu[flag: Flag.carry])
		#expect(!vm.cpu[flag: Flag.halfCarry])
		#expect(!vm.cpu[flag: Flag.subtract])
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
	}

	@Test("CCF complements carry and copies old carry into half-carry")
	func ccfCopiesOldCarryIntoHalfCarry() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.a = 0x28
		vm.cpu[flag: Flag.carry] = true
		vm.cpu[flag: Flag.halfCarry] = false
		vm.cpu[flag: Flag.subtract] = true

		let cycles = vm.execute([0x3F]) // CCF

		#expect(cycles == 4)
		#expect(!vm.cpu[flag: Flag.carry])
		#expect(vm.cpu[flag: Flag.halfCarry])
		#expect(!vm.cpu[flag: Flag.subtract])
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
	}

	@Test("CCF matches hardware vectors (subset)")
	func ccfMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/3f.json. Q is the flags
		// the previous instruction set, or 0 if it set none.
		//
		let vectors: [(initialA: UInt8, initialF: UInt8, initialQ: UInt8, finalA: UInt8, finalF: UInt8)] = [
			(151, 244, 244, 151, 197),
			(158, 252, 0, 158, 237),
			(247, 22, 22, 247, 37),
			(247, 106, 0, 247, 105),
			(144, 15, 15, 144, 20),
			(69, 40, 40, 69, 1),
			(14, 12, 0, 14, 13),
			(197, 191, 191, 197, 148),
			(68, 234, 234, 68, 193),
			(117, 49, 0, 117, 48),
			(176, 176, 0, 176, 161),
			(199, 62, 0, 199, 45)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00])
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF
			vm.cpu.q = vector.initialQ

			_ = vm.execute([0x3F]) // CCF

			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.q == vector.finalF, "vector \(index) Q mismatch")
		}
	}

	@Test("Q follows the flags: set by flag-setting instructions, cleared by others")
	func qFollowsTheFlags() throws {
		var vm = StepMachine(program: [
			0xB7,       // OR A: sets the flags, so Q = F
			0x37,       // SCF: bits 3 and 5 from A alone
			0x00,       // NOP: Q = 0
			0x37        // SCF: bits 3 and 5 from A | F
		])
		vm.cpu.a = 0x00

		_ = vm.step()
		#expect(vm.cpu.q == vm.cpu.f)
		vm.cpu.f |= Flag.bits3And5
		vm.cpu.q = vm.cpu.f

		_ = vm.step()
		#expect(vm.cpu.f & Flag.bits3And5 == 0, "SCF after a flag-setting instruction ignores F")
		#expect(vm.cpu.q == vm.cpu.f)

		vm.cpu.f |= Flag.bits3And5
		_ = vm.step()
		#expect(vm.cpu.q == 0)

		_ = vm.step()
		#expect(vm.cpu.f & Flag.bits3And5 == Flag.bits3And5, "SCF after NOP keeps F's bits 3 and 5")
	}

	@Test("CPL complements accumulator and updates undocumented bits from result")
	func cplUpdatesAccumulatorAndBits() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.a = 0x0F

		let cycles = vm.execute([0x2F]) // CPL

		#expect(cycles == 4)
		#expect(vm.cpu.a == 0xF0)
		#expect(vm.cpu[flag: Flag.halfCarry])
		#expect(vm.cpu[flag: Flag.subtract])
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(!vm.cpu[flag: Flag.bit3])
	}

	@Test("DAA handles addition correction and carry-out")
	func daaAdditionCorrection() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.a = 0x9A
		vm.cpu[flag: Flag.subtract] = false
		vm.cpu[flag: Flag.halfCarry] = false
		vm.cpu[flag: Flag.carry] = false

		let cycles = vm.execute([0x27]) // DAA

		#expect(cycles == 4)
		#expect(vm.cpu.a == 0x00)
		#expect(vm.cpu[flag: Flag.carry])
		#expect(vm.cpu[flag: Flag.zero])
		#expect(!vm.cpu[flag: Flag.subtract])
	}

	@Test("DAA handles subtraction correction with half-carry input")
	func daaSubtractionCorrection() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.a = 0x0F
		vm.cpu[flag: Flag.subtract] = true
		vm.cpu[flag: Flag.halfCarry] = true
		vm.cpu[flag: Flag.carry] = false

		let cycles = vm.execute([0x27]) // DAA

		#expect(cycles == 4)
		#expect(vm.cpu.a == 0x09)
		#expect(!vm.cpu[flag: Flag.carry])
		#expect(vm.cpu[flag: Flag.subtract])
	}

	@Test("DAA matches hardware vectors (subset)")
	func daaMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/27.json.
		//
		let vectors: [(initialA: UInt8, initialF: UInt8, finalA: UInt8, finalF: UInt8)] = [
			(243, 78, 147, 135),
			(81, 216, 87, 0),
			(133, 51, 31, 27),
			(95, 161, 197, 149),
			(158, 225, 4, 17),
			(156, 34, 54, 39),
			(163, 14, 67, 3),
			(215, 133, 55, 33),
			(49, 208, 55, 32),
			(109, 70, 103, 34),
			(127, 52, 133, 144),
			(33, 94, 27, 30)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00])
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF

			_ = vm.execute([0x27]) // DAA

			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
		}
	}

	@Test("NEG matches hardware vectors (subset)")
	func negMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 44.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, finalA: UInt8, finalF: UInt8)] = [
			(0xA811, 0xA813, 0x52, 0xFF, 0xAE, 0xBB),
			(0x71BB, 0x71BD, 0xBB, 0x26, 0x45, 0x13),
			(0x917E, 0x9180, 0x3C, 0x75, 0xC4, 0x93),
			(0xF779, 0xF77B, 0x5B, 0x41, 0xA5, 0xB3)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x44) // NEG
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF

			let cycles = vm.step()

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("RRD matches hardware vectors (subset)")
	func rrdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 67.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, hl: UInt16, initialMemory: UInt8, finalA: UInt8, finalF: UInt8, finalMemory: UInt8)] = [
			(0xF938, 0xF93A, 0x42, 0x44, 0x098F, 0x38, 0x48, 0x0C, 0x23),
			(0xF998, 0xF99A, 0x9D, 0xD3, 0x7992, 0x91, 0x91, 0x81, 0xD9),
			(0xEAA6, 0xEAA8, 0x83, 0x41, 0x8EC3, 0x26, 0x86, 0x81, 0x32),
			(0x4F15, 0x4F17, 0x4F, 0xFE, 0x2CB4, 0x9D, 0x4D, 0x0C, 0xF9)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x67) // RRD
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.write(vector.hl, vector.initialMemory)

			let cycles = vm.step()

			#expect(cycles == 18, "vector \(index) cycles mismatch")
			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(vector.hl) == vector.finalMemory, "vector \(index) memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("RLD matches hardware vectors (subset)")
	func rldMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6f.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, hl: UInt16, initialMemory: UInt8, finalA: UInt8, finalF: UInt8, finalMemory: UInt8)] = [
			(0xA11D, 0xA11F, 0x9F, 0x86, 0xA681, 0x83, 0x98, 0x88, 0x3F),
			(0xC090, 0xC092, 0x7B, 0x73, 0x0D6B, 0x22, 0x72, 0x25, 0x2B),
			(0x743C, 0x743E, 0xAE, 0xA5, 0xBC35, 0xB2, 0xAB, 0xA9, 0x2E),
			(0xDD6B, 0xDD6D, 0x9A, 0x5F, 0x55D4, 0x85, 0x98, 0x89, 0x5A)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x6F) // RLD
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.initialA
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.write(vector.hl, vector.initialMemory)

			let cycles = vm.step()

			#expect(cycles == 18, "vector \(index) cycles mismatch")
			#expect(vm.cpu.a == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(vector.hl) == vector.finalMemory, "vector \(index) memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPI matches hardware vectors (subset)")
	func cpiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a1.json.
		//
		let vectors: [(a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0x14, 0x84, 0x723D, 0x5877, 0x6B, 0x9E, 0x723E, 0x5876),
			(0xB1, 0xA5, 0x9AA2, 0x2607, 0x2E, 0xB7, 0x9AA3, 0x2606),
			(0x41, 0x58, 0x7748, 0x3F0F, 0x2C, 0x16, 0x7749, 0x3F0E),
			(0x34, 0x40, 0xEF49, 0xB2FC, 0x7C, 0xB6, 0xEF4A, 0xB2FB)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(0x0000, 0xED)
			vm.write(0x0001, 0xA1) // CPI
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.mem)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == 0x0002, "vector \(index) PC mismatch")
		}
	}

	@Test("CPIR matches hardware vectors for repeat and terminate paths (subset)")
	func cpirMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b1.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, repeats: Bool)] = [
			(0xE842, 0xE842, 0xA3, 0xCB, 0xBFF6, 0x1495, 0x91, 0x2F, 0xBFF7, 0x1494, true),
			(0x6B51, 0x6B51, 0x5C, 0xDC, 0xF140, 0x0E99, 0x8E, 0xBE, 0xF141, 0x0E98, true),
			(0xAE12, 0xAE14, 0xCC, 0xD0, 0x0E60, 0x334F, 0xCC, 0x46, 0x0E61, 0x334E, false),
			(0xA448, 0xA44A, 0x69, 0xBD, 0xFDD4, 0x1E51, 0x69, 0x47, 0xFDD5, 0x1E50, false)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB1) // CPIR
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.mem)

			let cycles = vm.step()

			#expect(cycles == (vector.repeats ? 21 : 16), "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPD matches hardware vectors (subset)")
	func cpdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a9.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0x3717, 0x3719, 0xF5, 0xF0, 0xBA2A, 0x97AC, 0x25, 0x86, 0xBA29, 0x97AB),
			(0x1430, 0x1432, 0x26, 0x0E, 0xD5A2, 0xA00D, 0xCA, 0x3E, 0xD5A1, 0xA00C),
			(0xFAD2, 0xFAD4, 0x33, 0x6D, 0x48E0, 0x78AE, 0xE4, 0x3F, 0x48DF, 0x78AD),
			(0x0B5E, 0x0B60, 0xCE, 0x0D, 0x6ACB, 0x8206, 0x10, 0xAF, 0x6ACA, 0x8205)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xA9) // CPD
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.mem)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPDR matches hardware vectors (subset)")
	func cpdrMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b9.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0xB4F3, 0xB4F3, 0x2F, 0x4F, 0x20AB, 0x2BD9, 0x4A, 0xA7, 0x20AA, 0x2BD8),
			(0xB5A0, 0xB5A0, 0x99, 0x35, 0x960C, 0x1D81, 0x90, 0x27, 0x960B, 0x1D80),
			(0x9BF0, 0x9BF0, 0x23, 0xFF, 0x57AD, 0xA116, 0x08, 0x1F, 0x57AC, 0xA115),
			(0xFF9D, 0xFF9D, 0xC0, 0x65, 0x5D68, 0xB75B, 0x42, 0x3F, 0x5D67, 0xB75A)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB9) // CPDR
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.mem)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDI matches hardware vectors (subset)")
	func ldiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a0.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0xCE39, 0xCE3B, 0x4A, 0xF3, 0xE765, 0xDA43, 0xEDCF, 0xE8, 0xE5, 0xE766, 0xDA44, 0xEDCE),
			(0x731C, 0x731E, 0x3D, 0x7A, 0x5C73, 0xDEE9, 0x4EF5, 0x36, 0x64, 0x5C74, 0xDEEA, 0x4EF4),
			(0xFBF2, 0xFBF4, 0x74, 0xE9, 0xF841, 0x06CA, 0x20E7, 0x8D, 0xC5, 0xF842, 0x06CB, 0x20E6),
			(0x152D, 0x152F, 0xA9, 0x9A, 0xE9C5, 0x616C, 0xE4BA, 0xB1, 0xAC, 0xE9C6, 0x616D, 0xE4B9)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xA0) // LDI
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.de = vector.de
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.src)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDD matches hardware vectors (subset)")
	func lddMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a8.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x048D, 0x048F, 0x87, 0xD9, 0x2A3D, 0xFF85, 0x4D61, 0xA7, 0xED, 0x2A3C, 0xFF84, 0x4D60),
			(0xD09C, 0xD09E, 0x6A, 0x27, 0x9CF8, 0x1B76, 0x5264, 0xBA, 0x05, 0x9CF7, 0x1B75, 0x5263),
			(0xD153, 0xD155, 0x17, 0x5A, 0x5582, 0xFAE5, 0x614E, 0x08, 0x6C, 0x5581, 0xFAE4, 0x614D),
			(0x3AEC, 0x3AEE, 0x7C, 0xD2, 0xA019, 0xD18C, 0x0DB9, 0xC6, 0xE4, 0xA018, 0xD18B, 0x0DB8)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xA8) // LDD
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.de = vector.de
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.src)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDIR matches hardware vectors (subset)")
	func ldirMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b0.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x2D25, 0x2D25, 0xB2, 0x22, 0xD07B, 0x5B54, 0x98EA, 0x89, 0x2C, 0xD07C, 0x5B55, 0x98E9),
			(0x11D4, 0x11D4, 0xDE, 0xDC, 0x5D41, 0x5780, 0xD0E4, 0x2E, 0xC4, 0x5D42, 0x5781, 0xD0E3),
			(0xCBD9, 0xCBD9, 0x24, 0x5B, 0xFD1D, 0xDF06, 0xA26A, 0x9E, 0x4D, 0xFD1E, 0xDF07, 0xA269),
			(0x1567, 0x1567, 0x8C, 0xA2, 0xBEAD, 0x2106, 0xE9DA, 0xD4, 0x84, 0xBEAE, 0x2107, 0xE9D9)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB0) // LDIR
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.de = vector.de
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.src)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDDR matches hardware vectors (subset)")
	func lddrMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b8.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x562B, 0x562B, 0x7A, 0x75, 0x94F7, 0x5022, 0x0C14, 0xAF, 0x45, 0x94F6, 0x5021, 0x0C13),
			(0x0862, 0x0862, 0x05, 0xD5, 0xCAFA, 0xF9D9, 0x5D05, 0x5E, 0xCD, 0xCAF9, 0xF9D8, 0x5D04),
			(0xAE76, 0xAE76, 0x60, 0x44, 0x79FA, 0x0C00, 0x3F4A, 0xEB, 0x6C, 0x79F9, 0x0BFF, 0x3F49),
			(0x1642, 0x1642, 0xDA, 0x00, 0x1B10, 0xA167, 0x7C3B, 0xC2, 0x04, 0x1B0F, 0xA166, 0x7C3A)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB8) // LDDR
			vm.cpu.pc = vector.initialPC
			vm.cpu.a = vector.a
			vm.cpu.f = vector.f
			vm.cpu.hl = vector.hl
			vm.cpu.de = vector.de
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.src)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INI matches hardware vectors (subset)")
	func iniMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a2.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xD3A9, 0xD3AB, 0x34, 0x550F, 0x6662, 0x5B, 0x24, 0x5510, 0x6562, 0x6662),
			(0x5CB7, 0x5CB9, 0xDA, 0x72D5, 0x40ED, 0x75, 0x3D, 0x72D6, 0x3FED, 0x40ED),
			(0x2773, 0x2775, 0xC9, 0xEFB6, 0x1C2E, 0xD5, 0x1B, 0xEFB7, 0x1B2E, 0x1C2E),
			(0x3F9B, 0x3F9D, 0xF6, 0xEEA4, 0xAB13, 0x26, 0xA8, 0xEEA5, 0xAA13, 0xAB13)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xA2) // INI
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IND matches hardware vectors (subset)")
	func indMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed aa.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x90BE, 0x90C0, 0x1B, 0xAAB0, 0xFA88, 0x29, 0xAC, 0xAAAF, 0xF988, 0xFA88),
			(0xAD64, 0xAD66, 0xB3, 0x757D, 0x7A12, 0xDB, 0x2E, 0x757C, 0x7912, 0x7A12),
			(0xCE02, 0xCE04, 0x2A, 0x5695, 0xC659, 0x6F, 0x80, 0x5694, 0xC559, 0xC659),
			(0x0251, 0x0253, 0x1D, 0xF2B0, 0x299C, 0xC6, 0x3B, 0xF2AF, 0x289C, 0x299C)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xAA) // IND
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUTI matches hardware vectors (subset)")
	func outiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a3.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xCA85, 0xCA87, 0x6F, 0x0590, 0xD80A, 0xF2, 0x97, 0x0591, 0xD70A, 0xD70A),
			(0x9301, 0x9303, 0x86, 0xD340, 0x388F, 0x9C, 0x22, 0xD341, 0x378F, 0x378F),
			(0xB0A5, 0xB0A7, 0x8B, 0x01AF, 0xB881, 0x9B, 0xB7, 0x01B0, 0xB781, 0xB781),
			(0x815B, 0x815D, 0x38, 0x1345, 0x1848, 0x72, 0x04, 0x1346, 0x1748, 0x1748)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xA3) // OUTI
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.sourceValue)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUTD matches hardware vectors (subset)")
	func outdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed ab.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xBA1C, 0xBA1E, 0x79, 0xDE11, 0xD993, 0xD0, 0x8E, 0xDE10, 0xD893, 0xD893),
			(0xF722, 0xF724, 0xE3, 0xC9FB, 0xDD58, 0xC0, 0x9F, 0xC9FA, 0xDC58, 0xDC58),
			(0xC9BC, 0xC9BE, 0xA2, 0x3E37, 0xE7D9, 0xD6, 0xB7, 0x3E36, 0xE6D9, 0xE6D9),
			(0xB6D3, 0xB6D5, 0x6A, 0x322B, 0xF3AB, 0xCD, 0xA6, 0x322A, 0xF2AB, 0xF2AB)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xAB) // OUTD
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.sourceValue)

			let cycles = vm.step()

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INIR repeat path matches hardware vectors (subset)")
	func inirRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b2.json (repeat cases).
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x7BD7, 0x7BD7, 0x74, 0x13B2, 0x6D9D, 0x76, 0x29, 0x13B3, 0x6C9D, 0x6D9D),
			(0x361D, 0x361D, 0x1B, 0x42E9, 0x3237, 0x9A, 0x22, 0x42EA, 0x3137, 0x3237),
			(0x845F, 0x845F, 0xBB, 0xB940, 0xB302, 0xBC, 0x86, 0xB941, 0xB202, 0xB302),
			(0x8B51, 0x8B51, 0x4C, 0x4A2E, 0xD516, 0x1A, 0x8C, 0x4A2F, 0xD416, 0xD516)
		]
		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB2) // INIR
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INDR repeat path matches hardware vectors (subset)")
	func indrRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed ba.json (repeat cases).
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x4776, 0x4776, 0xB6, 0xC4B7, 0x6206, 0x51, 0x04, 0xC4B6, 0x6106, 0x6206),
			(0x9F58, 0x9F58, 0x06, 0xBBB2, 0xFCD4, 0xB7, 0x8B, 0xBBB1, 0xFBD4, 0xFCD4),
			(0x05EB, 0x05EB, 0x7A, 0x1868, 0xB99F, 0x22, 0x84, 0x1867, 0xB89F, 0xB99F),
			(0xCE1C, 0xCE1C, 0xCE, 0x3CD2, 0x3739, 0x21, 0x08, 0x3CD1, 0x3639, 0x3739)
		]
		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xBA) // INDR
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.writePort(vector.portAddress, vector.inputValue)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OTIR repeat path matches hardware vectors (subset)")
	func otirRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b3.json (repeat cases).
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x5E36, 0x5E36, 0x7D, 0xF698, 0x49EA, 0x1D, 0x0C, 0xF699, 0x48EA, 0x48EA),
			(0x10EE, 0x10EE, 0xBE, 0xB4A3, 0xBAFA, 0xC6, 0x87, 0xB4A4, 0xB9FA, 0xB9FA),
			(0xA806, 0xA806, 0x8A, 0xAE69, 0xF901, 0xEA, 0xAB, 0xAE6A, 0xF801, 0xF801),
			(0xB24B, 0xB24B, 0xF2, 0x9115, 0x18A0, 0xAB, 0x26, 0x9116, 0x17A0, 0x17A0)
		]
		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xB3) // OTIR
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.sourceValue)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OTDR repeat path matches hardware vectors (subset)")
	func otdrRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed bb.json (repeat cases).
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xDD5F, 0xDD5F, 0x44, 0x125C, 0xE1A0, 0xD5, 0x9F, 0x125B, 0xE0A0, 0xE0A0),
			(0x52BF, 0x52BF, 0x51, 0xF013, 0xCFB8, 0xA2, 0x86, 0xF012, 0xCEB8, 0xCEB8),
			(0x50EA, 0x50EA, 0x3C, 0x12D1, 0x2683, 0x83, 0x07, 0x12D0, 0x2583, 0x2583),
			(0x7D6C, 0x7D6C, 0xFD, 0xD6AA, 0xFC6A, 0x7D, 0xAD, 0xD6A9, 0xFB6A, 0xFB6A)
		]
		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0xBB) // OTDR
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.hl
			vm.cpu.bc = vector.bc
			vm.write(vector.hl, vector.sourceValue)

			let cycles = vm.step()

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.readPort(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,BC matches hardware vectors (subset)")
	func sbcHLBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 42.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialBC: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x5B5F, 0x5B61, 0x47, 0xFB45, 0x6DFF, 0x9A, 0x8D45),
			(0x97F0, 0x97F2, 0xB2, 0x86F3, 0x7ECF, 0x1E, 0x0824),
			(0xB2ED, 0xB2EF, 0xFD, 0x31A4, 0xAE6B, 0x97, 0x8338),
			(0x10CA, 0x10CC, 0x3B, 0xFFE3, 0x25C7, 0x8A, 0xDA1B)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x42) // SBC HL,BC
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.bc = vector.initialBC

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,BC matches hardware vectors (subset)")
	func adcHLBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4a.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialBC: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0xA8DD, 0xA8DF, 0x1F, 0x37AD, 0xB0CF, 0xA8, 0xE87D),
			(0x68AA, 0x68AC, 0x66, 0xD359, 0xEC9F, 0xA9, 0xBFF8),
			(0xBDC1, 0xBDC3, 0x56, 0xC3FB, 0x80FB, 0x05, 0x44F6),
			(0xAD2B, 0xAD2D, 0xA0, 0xE43D, 0xB230, 0x81, 0x966D)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x4A) // ADC HL,BC
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.bc = vector.initialBC

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,DE matches hardware vectors (subset)")
	func sbcHLDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 52.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialDE: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x61D4, 0x61D6, 0x2C, 0x6AF1, 0x0ADA, 0x22, 0x6017),
			(0x224A, 0x224C, 0xFD, 0xAA13, 0x96AD, 0x02, 0x1365),
			(0x1A62, 0x1A64, 0x73, 0x273C, 0x1FCB, 0x12, 0x0770),
			(0xDBD7, 0xDBD9, 0xE2, 0x1F2D, 0xB8D2, 0x23, 0x665B)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x52) // SBC HL,DE
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.de = vector.initialDE

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,DE matches hardware vectors (subset)")
	func adcHLDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5a.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialDE: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x50D2, 0x50D4, 0xF2, 0x677B, 0x513D, 0xAC, 0xB8B8),
			(0x75C2, 0x75C4, 0xA7, 0x977A, 0x6DDA, 0x11, 0x0555),
			(0xDD3D, 0xDD3F, 0xA9, 0x4ADB, 0xA613, 0xB0, 0xF0EF),
			(0x9D62, 0x9D64, 0x50, 0x5F6F, 0xB753, 0x11, 0x16C2)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x5A) // ADC HL,DE
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.de = vector.initialDE

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,HL matches hardware vectors (subset)")
	func sbcHLHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 62.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0xC1D4, 0xC1D6, 0x72, 0xB85B, 0x42, 0x0000),
			(0x8DE1, 0x8DE3, 0x32, 0xBF5D, 0x42, 0x0000),
			(0xEF1E, 0xEF20, 0x69, 0x79E3, 0xBB, 0xFFFF),
			(0xECFF, 0xED01, 0xAA, 0x153B, 0x42, 0x0000)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x62) // SBC HL,HL
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,HL matches hardware vectors (subset)")
	func adcHLHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6a.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x0690, 0x0692, 0xDB, 0x0792, 0x08, 0x0F25),
			(0x69C1, 0x69C3, 0xAB, 0x4A23, 0x94, 0x9447),
			(0x7150, 0x7152, 0x9D, 0xEA03, 0x91, 0xD407),
			(0x6038, 0x603A, 0xB2, 0x83B4, 0x05, 0x0768)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x6A) // ADC HL,HL
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,SP matches hardware vectors (subset)")
	func sbcHLSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 72.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialSP: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x050A, 0x050C, 0x46, 0x54A1, 0x4BE1, 0x1A, 0x08C0),
			(0x8E1B, 0x8E1D, 0xCD, 0x7577, 0xD2D9, 0xA7, 0xA29D),
			(0xEE3B, 0xEE3D, 0xA5, 0x4CBC, 0xECC1, 0x1B, 0x5FFA),
			(0x4B6C, 0x4B6E, 0x9E, 0xDA8E, 0xBAFC, 0x1A, 0x1F92)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x72) // SBC HL,SP
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.sp = vector.initialSP

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,SP matches hardware vectors (subset)")
	func adcHLSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 7a.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialSP: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x4DD2, 0x4DD4, 0x76, 0xA348, 0x2D58, 0x90, 0xD0A0),
			(0x3F08, 0x3F0A, 0x91, 0xC051, 0x5FFE, 0x31, 0x2050),
			(0x363D, 0x363F, 0xAB, 0x40B5, 0xD51E, 0x01, 0x15D4),
			(0xD28F, 0xD291, 0x84, 0x9FA2, 0xAB8B, 0x1D, 0x4B2D)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x7A) // ADC HL,SP
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.cpu.sp = vector.initialSP

			let cycles = vm.step()

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),BC matches hardware vectors (subset)")
	func ldNNBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 43.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialBC: UInt16, finalF: UInt8, finalBC: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x8594, 0x8598, 0xE0, 0x88EB, 0xC288, 0xE0, 0xC288, 0x88, 0xC2),
			(0x853D, 0x8541, 0x83, 0x7D07, 0x8626, 0x83, 0x8626, 0x26, 0x86),
			(0x193B, 0x193F, 0xDD, 0x1863, 0x2DBB, 0xDD, 0x2DBB, 0xBB, 0x2D),
			(0x33FF, 0x3403, 0x99, 0x4A0D, 0xEBD3, 0x99, 0xEBD3, 0xD3, 0xEB)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x43) // LD (nn),BC
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.initialBC

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD BC,(nn) matches hardware vectors (subset)")
	func ldBCNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4b.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialBC: UInt16, finalF: UInt8, finalBC: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x646C, 0x6470, 0xDB, 0xBCA6, 0x2AF8, 0xDB, 0x462A, 0x2A, 0x46),
			(0x62A1, 0x62A5, 0xCA, 0xCBEF, 0x0AAF, 0xCA, 0x2731, 0x31, 0x27),
			(0xF40C, 0xF410, 0x8B, 0xDB32, 0x2DE3, 0x8B, 0xEFD5, 0xD5, 0xEF),
			(0x49AC, 0x49B0, 0x68, 0x58C6, 0xA0BE, 0x68, 0x13F7, 0xF7, 0x13)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x4B) // LD BC,(nn)
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.bc = vector.initialBC
			vm.write(vector.address, vector.sourceLow)
			vm.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.bc == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),DE matches hardware vectors (subset)")
	func ldNNDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 53.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialDE: UInt16, finalF: UInt8, finalDE: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x7E39, 0x7E3D, 0x84, 0xCBEF, 0x0DEC, 0x84, 0x0DEC, 0xEC, 0x0D),
			(0x1AD0, 0x1AD4, 0xEA, 0x90E6, 0xC992, 0xEA, 0xC992, 0x92, 0xC9),
			(0x485A, 0x485E, 0x60, 0xC057, 0xAA4C, 0x60, 0xAA4C, 0x4C, 0xAA),
			(0x14D4, 0x14D8, 0x72, 0xDED9, 0x88BC, 0x72, 0x88BC, 0xBC, 0x88)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x53) // LD (nn),DE
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.de = vector.initialDE

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD DE,(nn) matches hardware vectors (subset)")
	func ldDENNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5b.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialDE: UInt16, finalF: UInt8, finalDE: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0xCEE1, 0xCEE5, 0xC5, 0x48CB, 0x9222, 0xC5, 0x2691, 0x91, 0x26),
			(0x07C6, 0x07CA, 0x78, 0x312D, 0x3617, 0x78, 0x3BD8, 0xD8, 0x3B),
			(0x97C9, 0x97CD, 0xDC, 0xEEB4, 0xBAFF, 0xDC, 0x5C67, 0x67, 0x5C),
			(0x8999, 0x899D, 0xA8, 0xE926, 0x875E, 0xA8, 0xA79F, 0x9F, 0xA7)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x5B) // LD DE,(nn)
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.de = vector.initialDE
			vm.write(vector.address, vector.sourceLow)
			vm.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.de == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),HL matches hardware vectors (subset)")
	func ldNNHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 63.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialHL: UInt16, finalF: UInt8, finalHL: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x2304, 0x2308, 0x24, 0x116B, 0x679A, 0x24, 0x679A, 0x9A, 0x67),
			(0x2EAF, 0x2EB3, 0x5E, 0x74BB, 0x79EC, 0x5E, 0x79EC, 0xEC, 0x79),
			(0x5597, 0x559B, 0x0E, 0x22ED, 0x2415, 0x0E, 0x2415, 0x15, 0x24),
			(0x5E0C, 0x5E10, 0x60, 0xB6A0, 0x1306, 0x60, 0x1306, 0x06, 0x13)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x63) // LD (nn),HL
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD HL,(nn) matches hardware vectors (subset)")
	func ldHLNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6b.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialHL: UInt16, finalF: UInt8, finalHL: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x77AB, 0x77AF, 0xAA, 0x8EF8, 0xA704, 0xAA, 0xD821, 0x21, 0xD8),
			(0xE51A, 0xE51E, 0xDC, 0xB5A0, 0x4089, 0xDC, 0xA8C0, 0xC0, 0xA8),
			(0x3C08, 0x3C0C, 0xC9, 0x335B, 0xC196, 0xC9, 0xB792, 0x92, 0xB7),
			(0x58E6, 0x58EA, 0xA1, 0xD45C, 0x1072, 0xA1, 0xCDEB, 0xEB, 0xCD)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x6B) // LD HL,(nn)
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.hl = vector.initialHL
			vm.write(vector.address, vector.sourceLow)
			vm.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.hl == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),SP matches hardware vectors (subset)")
	func ldNNSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 73.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialSP: UInt16, finalF: UInt8, finalSP: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0xB310, 0xB314, 0xB9, 0xA7DB, 0x7DB0, 0xB9, 0x7DB0, 0xB0, 0x7D),
			(0xB356, 0xB35A, 0xF3, 0x86C9, 0x2427, 0xF3, 0x2427, 0x27, 0x24),
			(0xA7E5, 0xA7E9, 0x96, 0x898C, 0x609F, 0x96, 0x609F, 0x9F, 0x60),
			(0x7EC5, 0x7EC9, 0xFA, 0xC1F0, 0x935C, 0xFA, 0x935C, 0x5C, 0x93)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x73) // LD (nn),SP
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.sp = vector.initialSP

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.sp == vector.finalSP, "vector \(index) SP mismatch")
			#expect(vm.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD SP,(nn) matches hardware vectors (subset)")
	func ldSPNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 7b.json.
		//
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialSP: UInt16, finalF: UInt8, finalSP: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x00F9, 0x00FD, 0x55, 0x7394, 0x15A0, 0x55, 0x6BEE, 0xEE, 0x6B),
			(0x8DFB, 0x8DFF, 0xA7, 0x5E89, 0xF4D9, 0xA7, 0xA0A8, 0xA8, 0xA0),
			(0x3A0A, 0x3A0E, 0x6A, 0x2709, 0x5AEE, 0x6A, 0x9CCB, 0xCB, 0x9C),
			(0x84FE, 0x8502, 0x48, 0xF204, 0x001D, 0x48, 0x7254, 0x54, 0x72)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.write(vector.initialPC, 0xED)
			vm.write(vector.initialPC &+ 1, 0x7B) // LD SP,(nn)
			vm.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.cpu.pc = vector.initialPC
			vm.cpu.f = vector.initialF
			vm.cpu.sp = vector.initialSP
			vm.write(vector.address, vector.sourceLow)
			vm.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.cpu.sp == vector.finalSP, "vector \(index) SP mismatch")
			#expect(vm.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.cpu.pc == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADD HL,BC updates undocumented bits and preserves SZPV")
	func addHLBCUpdatesBitFlagsAndPreservesSZPV() throws {
		var vm = StepMachine(program: [0x09]) // ADD HL,BC
		vm.cpu.hl = 0x2000
		vm.cpu.bc = 0x0800
		vm.cpu[flag: Flag.sign] = true
		vm.cpu[flag: Flag.zero] = true
		vm.cpu[flag: Flag.parityOverflow] = true

		let cycles = vm.step()

		#expect(cycles == 11)
		#expect(vm.cpu.hl == 0x2800)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
		#expect(vm.cpu[flag: Flag.sign])
		#expect(vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.parityOverflow])
	}

	@Test("ADD IX,BC updates undocumented bits and preserves SZPV")
	func addIXBCUpdatesBitFlagsAndPreservesSZPV() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.ix = 0x2000
		vm.cpu.bc = 0x0800
		vm.cpu[flag: Flag.sign] = true
		vm.cpu[flag: Flag.zero] = true
		vm.cpu[flag: Flag.parityOverflow] = true

		let cycles = vm.execute([0xDD, 0x09]) // ADD IX,BC

		#expect(cycles == 15)
		#expect(vm.cpu.ix == 0x2800)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
		#expect(vm.cpu[flag: Flag.sign])
		#expect(vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.parityOverflow])
	}

	@Test("ADD IY,BC updates undocumented bits and preserves SZPV")
	func addIYBCUpdatesBitFlagsAndPreservesSZPV() throws {
		var vm = StepMachine(program: [0x00])
		vm.cpu.iy = 0x2000
		vm.cpu.bc = 0x0800
		vm.cpu[flag: Flag.sign] = true
		vm.cpu[flag: Flag.zero] = true
		vm.cpu[flag: Flag.parityOverflow] = true

		let cycles = vm.execute([0xFD, 0x09]) // ADD IY,BC

		#expect(cycles == 15)
		#expect(vm.cpu.iy == 0x2800)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
		#expect(vm.cpu[flag: Flag.sign])
		#expect(vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.parityOverflow])
	}

	@Test("Maskable interrupt request is serviced between instructions")
	func maskableInterruptRequestIsServicedBetweenInstructions() throws {
		var vm = StepMachine(program: [
			0xFB, // EI
			0x00, // NOP
			0x76  // HALT (should not execute before interrupt service)
		])
		vm.cpu.sp = 0xFFFE

		_ = vm.step() // EI
		vm.cpu.interruptLine = true
		_ = vm.step() // NOP (EI delay slot)
		let cycles = vm.step() // interrupt service

		#expect(cycles == 13)
		#expect(vm.cpu.pc == 0x0038)
		#expect(vm.cpu.sp == 0xFFFC)
		let returnAddress: UInt16 = vm.readWord(0xFFFC)
		#expect(returnAddress == 0x0002)
		#expect(!vm.cpu.iff1)
	}

	@Test("Maskable interrupt in IM2 uses I:FF vector table")
	func maskableInterruptRequestUsesIM2VectorTable() throws {
		var vm = StepMachine(program: [0x00]) // NOP at PC=0
		vm.cpu.pc = 0x0000
		vm.cpu.sp = 0xFFFE
		vm.cpu.i = 0x12
		vm.cpu.interruptMode = 2
		vm.cpu.iff1 = true
		vm.write(0x12FF, 0x78)
		vm.write(0x1300, 0x56)
		vm.cpu.interruptLine = true

		let cycles = vm.step()

		#expect(cycles == 19)
		#expect(vm.cpu.pc == 0x5678)
		#expect(vm.cpu.sp == 0xFFFC)
		let returnAddress: UInt16 = vm.readWord(0xFFFC)
		#expect(returnAddress == 0x0000)
		#expect(!vm.cpu.iff1)
		#expect(!vm.cpu.iff2)
	}

	@Test("DI cancels EI deferred-enable window and prevents servicing pending interrupts")
	func diCancelsDeferredEnableAndBlocksPendingInterruptService() throws {
		var vm = StepMachine(program: [
			0xFB, // EI
			0xF3, // DI
			0x00  // NOP
		])
		vm.cpu.sp = 0xFFFE

		_ = vm.step() // EI
		vm.cpu.interruptLine = true

		let diCycles = vm.step()  // DI
		let nopCycles = vm.step() // NOP (must not be interrupted)

		#expect(diCycles == 4)
		#expect(nopCycles == 4)
		#expect(vm.cpu.pc == 0x0003)
		#expect(vm.cpu.sp == 0xFFFE)
		#expect(!vm.cpu.iff1)
		#expect(!vm.cpu.iff2)
		#expect(!vm.cpu.isAfterEI)
		#expect(vm.cpu.interruptLine)
	}

	@Test("Maskable interrupt service exits HALT and pushes HALT+1 return address")
	func maskableInterruptServiceExitsHaltState() throws {
		var vm = StepMachine(program: [
			0x76, // HALT
			0x00  // NOP (address that should be pushed on interrupt)
		])
		vm.cpu.sp = 0xFFFE
		vm.cpu.iff1 = true
		vm.cpu.iff2 = true

		let haltCycles = vm.step()
		vm.cpu.interruptLine = true
		let interruptCycles = vm.step()

		#expect(haltCycles == 4)
		#expect(interruptCycles == 13)
		#expect(vm.cpu.pc == 0x0038)
		#expect(vm.cpu.sp == 0xFFFC)
		#expect(!vm.cpu.isHalted)
		let returnAddress: UInt16 = vm.readWord(0xFFFC)
		#expect(returnAddress == 0x0001)
	}

	@Test("RETN restores IFF1 from IFF2 and pops return address")
	func retnRestoresIFF1AndPopsReturnAddress() throws {
		var vm = StepMachine(program: [0xED, 0x45]) // RETN
		vm.cpu.sp = 0x9000
		vm.write(0x9000, 0x34)
		vm.write(0x9001, 0x12)
		vm.cpu.iff1 = false
		vm.cpu.iff2 = true

		let cycles = vm.step()

		#expect(cycles == 14)
		#expect(vm.cpu.pc == 0x1234)
		#expect(vm.cpu.sp == 0x9002)
		#expect(vm.cpu.iff1)
		#expect(vm.cpu.iff2)
	}

	@Test("RETI mirrors RETN CPU state changes")
	func retiRestoresIFF1AndPopsReturnAddress() throws {
		var vm = StepMachine(program: [0xED, 0x4D]) // RETI
		vm.cpu.sp = 0xA000
		vm.write(0xA000, 0xAD)
		vm.write(0xA001, 0xDE)
		vm.cpu.iff1 = true
		vm.cpu.iff2 = false

		let cycles = vm.step()

		#expect(cycles == 14)
		#expect(vm.cpu.pc == 0xDEAD)
		#expect(vm.cpu.sp == 0xA002)
		#expect(!vm.cpu.iff1)
		#expect(!vm.cpu.iff2)
	}

	@Test("RETN alias encodings share RETN behavior")
	func retnAliasEncodingsShareBehavior() throws {
		let aliases: [UInt8] = [0x45, 0x55, 0x5D, 0x65, 0x6D, 0x75, 0x7D]

		for (index, opcode) in aliases.enumerated() {
			var vm = StepMachine(program: [0xED, opcode])
			vm.cpu.sp = 0x8800
			vm.write(0x8800, 0x00)
			vm.write(0x8801, 0x20)
			vm.cpu.iff1 = false
			vm.cpu.iff2 = true

			let cycles = vm.step()

			#expect(cycles == 14, "alias \(index) cycles mismatch")
			#expect(vm.cpu.pc == 0x2000, "alias \(index) PC mismatch")
			#expect(vm.cpu.sp == 0x8802, "alias \(index) SP mismatch")
			#expect(vm.cpu.iff1, "alias \(index) IFF1 mismatch")
			#expect(vm.cpu.iff2, "alias \(index) IFF2 mismatch")
		}
	}

	@Test("CB SET on (HL) writes memory and returns correct cycle count")
	func cbSetOnHLWritesMemory() throws {
		var vm = StepMachine(program: [0xCB, 0xC6]) // SET 0,(HL)
		vm.cpu.hl = 0x2000
		vm.write(0x2000, 0x00)

		let cycles = vm.step()

		#expect(cycles == 15)
		#expect(vm.read(0x2000) == 0x01)
		#expect(vm.cpu.pc == 0x0002)
	}

	@Test("CB opcode semantics match rotate/bit/set/reset specification matrix")
	func cbOpcodeSemanticsMatchSpecificationMatrix() throws {
		let address: UInt16 = 0x5234

		for byte in UInt8.min...UInt8.max {
			let group = byte >> 6
			let y = (byte >> 3) & 0x07
			let z = byte & 0x07
			let initialFlags: UInt8 = 0xA5
			let source = byte &* 0x2B &+ 0x41
			var vm = StepMachine(program: [0xCB, byte])
			vm.cpu.b = 0x10
			vm.cpu.c = 0x20
			vm.cpu.d = 0x30
			vm.cpu.e = 0x40
			vm.cpu.a = 0x70
			vm.cpu.hl = address
			vm.cpu.f = initialFlags

			if z == 0x06 {
				vm.write(address, source)
			}
			else {
				setPrimaryRegister(code: z, value: source, in: &vm)
			}

			let beforeRegisters = snapshotPrimaryRegisters(in: vm)
			let beforeMemory = vm.read(address)
			let carryIn = (initialFlags & Flag.carry) != 0
			let expected = expectedIndexedBitResult(opcodeByte: byte, source: source, carryIn: carryIn, initialFlags: initialFlags)
			let expectedCycles = expectedCyclesForCBOpcode(group: group, z: z)

			let cycles = vm.step()

			let context = "CB opcode 0x\(String(format: "%02X", byte))"
			#expect(cycles == expectedCycles, "\(context) cycles mismatch")
			#expect(vm.cpu.pc == 0x0002, "\(context) PC mismatch")

			switch group {
				case 0x00, 0x02, 0x03:
					if z == 0x06 {
						#expect(vm.read(address) == expected.result, "\(context) memory target mismatch")
					}
					else {
						#expect(primaryRegister(code: z, in: vm) == expected.result, "\(context) register target mismatch")
						#expect(vm.read(address) == beforeMemory, "\(context) memory should not change")
					}
				case 0x01:
					#expect(vm.read(address) == beforeMemory, "\(context) memory should not change for BIT")
					for code in [UInt8(0x00), 0x01, 0x02, 0x03, 0x04, 0x05, 0x07] {
						#expect(primaryRegister(code: code, in: vm) == beforeRegisters[Int(code)], "\(context) register 0x\(String(format: "%02X", code)) unexpectedly changed")
					}
				default:
					Issue.record("\(context) hit invalid group")
			}

			if group == 0x01 {
				let undocumentedSource: UInt8 = (z == 0x06) ? UInt8(truncatingIfNeeded: address >> 8) : source
				let expectedFlags = expectedBitFlags(
					bit: y,
					source: source,
					undocumentedSource: undocumentedSource,
					initialFlags: initialFlags
				)
				#expect(vm.cpu.f == expectedFlags, "\(context) BIT flags mismatch")
			}
			else {
				#expect(vm.cpu.f == expected.flags, "\(context) flags mismatch")
			}

			if z != 0x06 && group != 0x01 {
				for code in [UInt8(0x00), 0x01, 0x02, 0x03, 0x04, 0x05, 0x07] where code != z {
					#expect(primaryRegister(code: code, in: vm) == beforeRegisters[Int(code)], "\(context) register 0x\(String(format: "%02X", code)) unexpectedly changed")
				}
			}
		}
	}

	@Test("INC B sets overflow flag only on 7F->80 transition")
	func incBSetsOverflowOnSignedWrap() throws {
		var vm = StepMachine(program: [
			0x06, 0x7F, // LD B,7Fh
			0x04        // INC B
		])
		vm.cpu[flag: Flag.carry] = true

		_ = vm.step()
		_ = vm.step()

		#expect(vm.cpu.b == 0x80)
		#expect(vm.cpu[flag: Flag.parityOverflow])
		#expect(vm.cpu[flag: Flag.sign])
		#expect(!vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.carry])
	}

	@Test("DEC B sets overflow flag only on 80->7F transition")
	func decBSetsOverflowOnSignedWrap() throws {
		var vm = StepMachine(program: [
			0x06, 0x80, // LD B,80h
			0x05        // DEC B
		])
		vm.cpu[flag: Flag.carry] = true

		_ = vm.step()
		_ = vm.step()

		#expect(vm.cpu.b == 0x7F)
		#expect(vm.cpu[flag: Flag.parityOverflow])
		#expect(!vm.cpu[flag: Flag.sign])
		#expect(!vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.carry])
	}

	@Test("INC B updates undocumented flag bits from result")
	func incBUpdatesBit3AndBit5FromResult() throws {
		var vm = StepMachine(program: [
			0x06, 0x1F, // LD B,1Fh
			0x04        // INC B -> 20h
		])

		_ = vm.step()
		_ = vm.step()

		#expect(vm.cpu.b == 0x20)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(!vm.cpu[flag: Flag.bit3])
	}

	@Test("DEC B updates undocumented flag bits from result")
	func decBUpdatesBit3AndBit5FromResult() throws {
		var vm = StepMachine(program: [
			0x06, 0x09, // LD B,09h
			0x05        // DEC B -> 08h
		])

		_ = vm.step()
		_ = vm.step()

		#expect(vm.cpu.b == 0x08)
		#expect(!vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
	}

	@Test("DEC (HL) writes decremented value back to memory")
	func decHLWritesBackToMemory() throws {
		var vm = StepMachine(program: [0x35]) // DEC (HL)
		vm.cpu.hl = 0x2100
		vm.write(0x2100, 0x01)

		let cycles = vm.step()

		#expect(cycles == 11)
		#expect(vm.read(0x2100) == 0x00)
		#expect(vm.cpu[flag: Flag.zero])
	}

	@Test("INC (HL) sets overflow flag on 7F->80 transition")
	func incHLSetsOverflowOnSignedWrap() throws {
		var vm = StepMachine(program: [0x34]) // INC (HL)
		vm.cpu.hl = 0x2200
		vm.write(0x2200, 0x7F)

		_ = vm.step()

		#expect(vm.read(0x2200) == 0x80)
		#expect(vm.cpu[flag: Flag.parityOverflow])
		#expect(vm.cpu[flag: Flag.sign])
		#expect(!vm.cpu[flag: Flag.zero])
	}

	@Test("INC (HL) and DEC (HL) update undocumented flag bits from result")
	func incDecHLUpdateBit3AndBit5FromResult() throws {
		var vm = StepMachine(program: [
			0x34, // INC (HL)
			0x35  // DEC (HL)
		])
		vm.cpu.hl = 0x2300
		vm.write(0x2300, 0x1F)

		_ = vm.step() // 1F -> 20
		#expect(vm.read(0x2300) == 0x20)
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(!vm.cpu[flag: Flag.bit3])

		_ = vm.step() // 20 -> 1F
		#expect(vm.read(0x2300) == 0x1F)
		#expect(!vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
	}

	@Test("DDCB rotate updates indexed memory and destination register")
	func ddcbRotateUpdatesMemoryAndRegister() throws {
		var vm = StepMachine(program: [0xDD, 0xCB, 0x01, 0x00]) // RLC (IX+1),B
		vm.cpu.ix = 0x2000
		vm.write(0x2001, 0x81)

		let cycles = vm.step()

		#expect(cycles == 23)
		#expect(vm.read(0x2001) == 0x03)
		#expect(vm.cpu.b == 0x03)
		#expect(vm.cpu[flag: Flag.carry])
		#expect(vm.cpu.pc == 0x0004)
	}

	@Test("FDCB BIT checks indexed memory and keeps carry flag")
	func fdcbBitChecksMemoryAndKeepsCarry() throws {
		var vm = StepMachine(program: [0xFD, 0xCB, 0x00, 0x40]) // BIT 0,(IY+0)
		vm.cpu.iy = 0x3000
		vm.write(0x3000, 0x00)
		vm.cpu[flag: Flag.carry] = true

		let cycles = vm.step()

		#expect(cycles == 20)
		#expect(vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.parityOverflow])
		#expect(vm.cpu[flag: Flag.halfCarry])
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(!vm.cpu[flag: Flag.bit3])
		#expect(vm.cpu[flag: Flag.carry])
		#expect(vm.cpu.pc == 0x0004)
	}

	@Test("BIT (HL) sources undocumented flag bits from WZ's high byte")
	func bitHLUndocumentedBitsUseWZHighByte() throws {
		var vm = StepMachine(program: [0xCB, 0x46]) // BIT 0,(HL)
		vm.cpu.hl = 0x2800
		vm.cpu.wz = 0x2800
		vm.write(0x2800, 0x00)

		_ = vm.step()

		#expect(vm.cpu[flag: Flag.zero])
		#expect(vm.cpu[flag: Flag.halfCarry])
		#expect(vm.cpu[flag: Flag.bit5])
		#expect(vm.cpu[flag: Flag.bit3])
	}

	@Test("DDCB BIT matches hardware vectors (subset)")
	func ddcbBitMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 46.json.
		//
		let vectors: [(ix: UInt16, displacement: UInt8, memoryValue: UInt8, initialF: UInt8, finalF: UInt8)] = [
			(0xDB03, 0xA0, 0x5F, 0xB2, 0x18),
			(0x27D9, 0x69, 0x46, 0x1A, 0x7C),
			(0xC083, 0x86, 0xCE, 0x7D, 0x55),
			(0xC24A, 0x83, 0x08, 0xDD, 0x55)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xDD, 0xCB, vector.displacement, 0x46]) // BIT 0,(IX+d)
			vm.cpu.ix = vector.ix
			vm.cpu.f = vector.initialF
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.memoryValue)

			_ = vm.step()

			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
		}
	}

	@Test("FDCB BIT matches hardware vectors (subset)")
	func fdcbBitMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 46.json.
		//
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, memoryValue: UInt8)] = [
			(0x96E0, 0x0C, 0xD8, 0x54, 0x40),
			(0xA630, 0xD6, 0x97, 0x31, 0x41),
			(0x7180, 0xB6, 0x28, 0x74, 0xA0),
			(0x9C8B, 0x32, 0x55, 0x19, 0xBD)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xFD, 0xCB, vector.displacement, 0x46]) // BIT 0,(IY+d)
			vm.cpu.iy = vector.iy
			vm.cpu.f = vector.initialF
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.memoryValue)

			let cycles = vm.step()

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.memoryValue, "vector \(index) memory should be unchanged")
		}
	}

	@Test("DDCB RLC indexed memory matches hardware vectors (subset)")
	func ddcbRlcIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 06.json.
		//
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x62D3, 0xFD, 0x36, 0xA0, 0x51, 0xA2),
			(0x217D, 0x7B, 0x8B, 0x09, 0x85, 0x0B),
			(0x4120, 0x08, 0x16, 0xA9, 0xDF, 0xBF),
			(0x6C84, 0x1A, 0x85, 0x85, 0xCA, 0x95)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xDD, 0xCB, vector.displacement, 0x06]) // RLC (IX+d)
			vm.cpu.ix = vector.ix
			vm.cpu.f = vector.initialF
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB RLC indexed memory matches hardware vectors (subset)")
	func fdcbRlcIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 06.json.
		//
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x5680, 0xC8, 0x4E, 0x09, 0x85, 0x0B),
			(0x21B1, 0x47, 0xC0, 0x09, 0x85, 0x0B),
			(0x5890, 0x4E, 0xC7, 0x25, 0x90, 0x21),
			(0x9CEE, 0xF2, 0x30, 0x88, 0x6E, 0xDC)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xFD, 0xCB, vector.displacement, 0x06]) // RLC (IY+d)
			vm.cpu.iy = vector.iy
			vm.cpu.f = vector.initialF
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DDCB RES indexed memory matches hardware vectors (subset)")
	func ddcbResIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 86.json.
		//
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x5905, 0xC1, 0x75, 0x75, 0xF7, 0xF6),
			(0xF8FC, 0x87, 0x93, 0x93, 0x4C, 0x4C),
			(0x5B62, 0x14, 0xAA, 0xAA, 0x96, 0x96),
			(0x5055, 0x51, 0x80, 0x80, 0x37, 0x36)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xDD, 0xCB, vector.displacement, 0x86]) // RES 0,(IX+d)
			vm.cpu.ix = vector.ix
			vm.cpu.f = vector.initialF
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB RES indexed memory matches hardware vectors (subset)")
	func fdcbResIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 86.json.
		//
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0xADDF, 0xA8, 0xB8, 0xB8, 0xFD, 0xFC),
			(0x00E2, 0x7E, 0xF0, 0xF0, 0x25, 0x24),
			(0xB7E3, 0xD2, 0xC5, 0xC5, 0x04, 0x04),
			(0x5CC4, 0xAC, 0x72, 0x72, 0x96, 0x96)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xFD, 0xCB, vector.displacement, 0x86]) // RES 0,(IY+d)
			vm.cpu.iy = vector.iy
			vm.cpu.f = vector.initialF
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DDCB SET indexed memory matches hardware vectors (subset)")
	func ddcbSetIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ c6.json.
		//
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x593E, 0x38, 0x79, 0x79, 0x4C, 0x4D),
			(0xE68F, 0x67, 0xD9, 0xD9, 0xA6, 0xA7),
			(0x94D6, 0xF8, 0x08, 0x08, 0xCA, 0xCB),
			(0x0F31, 0xBE, 0xA4, 0xA4, 0xB8, 0xB9)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xDD, 0xCB, vector.displacement, 0xC6]) // SET 0,(IX+d)
			vm.cpu.ix = vector.ix
			vm.cpu.f = vector.initialF
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB SET indexed memory matches hardware vectors (subset)")
	func fdcbSetIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ c6.json.
		//
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0xEF84, 0x5F, 0xD8, 0xD8, 0xE2, 0xE3),
			(0x878D, 0x31, 0x68, 0x68, 0xC2, 0xC3),
			(0xF95B, 0xE3, 0x5E, 0x5E, 0x71, 0x71),
			(0x4DC6, 0x40, 0x60, 0x60, 0x3C, 0x3D)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: [0xFD, 0xCB, vector.displacement, 0xC6]) // SET 0,(IY+d)
			vm.cpu.iy = vector.iy
			vm.cpu.f = vector.initialF
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.write(address, vector.source)

			let cycles = vm.step()

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.cpu.f == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DDCB/FDCB non-BIT indexed opcodes mirror memory result into destination register")
	func ddcbFdcbNonBitOpcodesUpdateMemoryAndRegisterDestination() throws {
		struct PrefixVector {
			let prefix: UInt8
			let name: String
			let setIndexRegister: (inout StepMachine, UInt16) -> Void
		}

		let prefixes: [PrefixVector] = [
			.init(prefix: 0xDD, name: "DDCB", setIndexRegister: { vm, value in vm.cpu.ix = value }),
			.init(prefix: 0xFD, name: "FDCB", setIndexRegister: { vm, value in vm.cpu.iy = value })
		]

		let displacement: UInt8 = 0xF7
		let baseAddress: UInt16 = 0x4A20
		let address = baseAddress &+ UInt16(bitPattern: Int16(Int8(bitPattern: displacement)))

		for prefix in prefixes {
			for byte in UInt8.min...UInt8.max {
				let group = byte >> 6
				let z = byte & 0x07
				guard group != 0x01, z != 0x06 else {
					continue
				}

				let source = byte &* 0x3D &+ 0x27
				let initialFlags: UInt8 = 0xA5
				var vm = StepMachine(program: [prefix.prefix, 0xCB, displacement, byte])
				prefix.setIndexRegister(&vm, baseAddress)
				vm.cpu.b = 0x11
				vm.cpu.c = 0x22
				vm.cpu.d = 0x33
				vm.cpu.e = 0x44
				vm.cpu.h = 0x55
				vm.cpu.l = 0x66
				vm.cpu.a = 0x77
				vm.cpu.f = initialFlags
				vm.write(address, source)

				let beforeRegisters = snapshotPrimaryRegisters(in: vm)
				let carryIn = (initialFlags & Flag.carry) != 0
				let expected = expectedIndexedBitResult(opcodeByte: byte, source: source, carryIn: carryIn, initialFlags: initialFlags)

				let cycles = vm.step()

				let context = "\(prefix.name) opcode 0x\(String(format: "%02X", byte))"
				#expect(cycles == 23, "\(context) cycles mismatch")
				#expect(vm.cpu.pc == 0x0004, "\(context) PC mismatch")
				#expect(vm.read(address) == expected.result, "\(context) memory mismatch")
				#expect(primaryRegister(code: z, in: vm) == expected.result, "\(context) destination register mismatch")
				#expect(vm.cpu.f == expected.flags, "\(context) flags mismatch")

				for code in [UInt8(0x00), 0x01, 0x02, 0x03, 0x04, 0x05, 0x07] where code != z {
					#expect(primaryRegister(code: code, in: vm) == beforeRegisters[Int(code)], "\(context) register 0x\(String(format: "%02X", code)) unexpectedly changed")
				}
			}
		}
	}

	@Test("DDCB/FDCB BIT opcodes affect only flags using indexed address bits")
	func ddcbFdcbBitOpcodesOnlyAffectFlags() throws {
		struct PrefixVector {
			let prefix: UInt8
			let name: String
			let setIndexRegister: (inout StepMachine, UInt16) -> Void
		}

		let prefixes: [PrefixVector] = [
			.init(prefix: 0xDD, name: "DDCB", setIndexRegister: { vm, value in vm.cpu.ix = value }),
			.init(prefix: 0xFD, name: "FDCB", setIndexRegister: { vm, value in vm.cpu.iy = value })
		]

		let displacement: UInt8 = 0x92
		let baseAddress: UInt16 = 0x6D40
		let address = baseAddress &+ UInt16(bitPattern: Int16(Int8(bitPattern: displacement)))

		for prefix in prefixes {
			for byte in UInt8(0x40)...UInt8(0x7F) {
				let bit = (byte >> 3) & 0x07
				let source = byte &* 0x57 &+ 0x3A
				let initialFlags: UInt8 = 0xA5
				var vm = StepMachine(program: [prefix.prefix, 0xCB, displacement, byte])
				prefix.setIndexRegister(&vm, baseAddress)
				vm.cpu.b = 0x10
				vm.cpu.c = 0x20
				vm.cpu.d = 0x30
				vm.cpu.e = 0x40
				vm.cpu.h = 0x50
				vm.cpu.l = 0x60
				vm.cpu.a = 0x70
				vm.cpu.f = initialFlags
				vm.write(address, source)

				let beforeRegisters = snapshotPrimaryRegisters(in: vm)
				let expectedFlags = expectedBitFlags(
					bit: bit,
					source: source,
					undocumentedSource: UInt8(truncatingIfNeeded: address >> 8),
					initialFlags: initialFlags
				)

				let cycles = vm.step()

				let context = "\(prefix.name) BIT opcode 0x\(String(format: "%02X", byte))"
				#expect(cycles == 20, "\(context) cycles mismatch")
				#expect(vm.cpu.pc == 0x0004, "\(context) PC mismatch")
				#expect(vm.read(address) == source, "\(context) memory should not change")
				#expect(vm.cpu.f == expectedFlags, "\(context) flags mismatch")

				for code in [UInt8(0x00), 0x01, 0x02, 0x03, 0x04, 0x05, 0x07] {
					#expect(primaryRegister(code: code, in: vm) == beforeRegisters[Int(code)], "\(context) register 0x\(String(format: "%02X", code)) unexpectedly changed")
				}
			}
		}
	}

	@Test("DD prefix falls back to base opcode for non-IX instruction")
	func ddPrefixFallsBackToBaseOpcode() throws {
		var vm = StepMachine(program: [0xDD, 0x3E, 0x42]) // DD + LD A,42h

		let cycles = vm.step()

		#expect(cycles == 11)
		#expect(vm.cpu.a == 0x42)
		#expect(vm.cpu.pc == 0x0003)
	}

	@Test("DD indexed register and addressing instructions update state correctly")
	func ddIndexedRegisterAndAddressingInstructionsBehaveCorrectly() throws {
		var vm = StepMachine(program: [
			0xDD, 0x21, 0x34, 0x12, // LD IX,1234h
			0xDD, 0x24,             // INC IXH
			0xDD, 0x2D,             // DEC IXL
			0xDD, 0x74, 0x02,       // LD (IX+2),H
			0xDD, 0x46, 0xFE,       // LD B,(IX-2)
			0xDD, 0xE3,             // EX (SP),IX
			0xDD, 0xE9              // JP (IX)
		])
		vm.cpu[flag: Flag.carry] = true
		vm.cpu.h = 0xAA
		vm.cpu.sp = 0x9000
		vm.writeWord(UInt16(0xBEEF), at: 0x9000)

		let ldIxCycles = vm.step()
		#expect(ldIxCycles == 14)
		#expect(vm.cpu.ix == 0x1234)

		let incIxhCycles = vm.step()
		#expect(incIxhCycles == 8)
		#expect(vm.cpu.ix == 0x1334)
		#expect(vm.cpu[flag: Flag.carry]) // preserved by INC
		#expect(!vm.cpu[flag: Flag.subtract])

		let decIxlCycles = vm.step()
		#expect(decIxlCycles == 8)
		#expect(vm.cpu.ix == 0x1333)
		#expect(vm.cpu[flag: Flag.carry]) // preserved by DEC
		#expect(vm.cpu[flag: Flag.subtract])

		vm.write(0x1331, 0x77)

		let ldIndexedFromHCycles = vm.step()
		#expect(ldIndexedFromHCycles == 19)
		#expect(vm.read(0x1335) == 0xAA)

		let ldBIndexedCycles = vm.step()
		#expect(ldBIndexedCycles == 19)
		#expect(vm.cpu.b == 0x77)

		let exSpIxCycles = vm.step()
		#expect(exSpIxCycles == 23)
		#expect(vm.cpu.ix == 0xBEEF)
		let newStackValue: UInt16 = vm.readWord(0x9000)
		#expect(newStackValue == 0x1333)

		let jpIxCycles = vm.step()
		#expect(jpIxCycles == 8)
		#expect(vm.cpu.pc == 0xBEEF)
	}

	@Test("FD prefix falls back to base opcode for non-IY instruction")
	func fdPrefixFallsBackToBaseOpcode() throws {
		var vm = StepMachine(program: [0xFD, 0x06, 0x99]) // FD + LD B,99h

		let cycles = vm.step()

		#expect(cycles == 11)
		#expect(vm.cpu.b == 0x99)
		#expect(vm.cpu.pc == 0x0003)
	}

	@Test("FD indexed register and addressing instructions update state correctly")
	func fdIndexedRegisterAndAddressingInstructionsBehaveCorrectly() throws {
		var vm = StepMachine(program: [
			0xFD, 0x21, 0x78, 0x56, // LD IY,5678h
			0xFD, 0x24,             // INC IYH
			0xFD, 0x2D,             // DEC IYL
			0xFD, 0x75, 0x01,       // LD (IY+1),L
			0xFD, 0x4E, 0xFF,       // LD C,(IY-1)
			0xFD, 0xE3,             // EX (SP),IY
			0xFD, 0xE9              // JP (IY)
		])
		vm.cpu[flag: Flag.carry] = true
		vm.cpu.l = 0x5A
		vm.cpu.sp = 0x9100
		vm.writeWord(UInt16(0xCAFE), at: 0x9100)

		let ldIyCycles = vm.step()
		#expect(ldIyCycles == 14)
		#expect(vm.cpu.iy == 0x5678)

		let incIyhCycles = vm.step()
		#expect(incIyhCycles == 8)
		#expect(vm.cpu.iy == 0x5778)
		#expect(vm.cpu[flag: Flag.carry]) // preserved by INC

		let decIylCycles = vm.step()
		#expect(decIylCycles == 8)
		#expect(vm.cpu.iy == 0x5777)
		#expect(vm.cpu[flag: Flag.carry]) // preserved by DEC

		vm.write(0x5776, 0x91)

		let ldIndexedFromLCycles = vm.step()
		#expect(ldIndexedFromLCycles == 19)
		#expect(vm.read(0x5778) == 0x5A)

		let ldCIndexedCycles = vm.step()
		#expect(ldCIndexedCycles == 19)
		#expect(vm.cpu.c == 0x91)

		let exSpIyCycles = vm.step()
		#expect(exSpIyCycles == 23)
		#expect(vm.cpu.iy == 0xCAFE)
		let newStackValue: UInt16 = vm.readWord(0x9100)
		#expect(newStackValue == 0x5777)

		let jpIyCycles = vm.step()
		#expect(jpIyCycles == 8)
		#expect(vm.cpu.pc == 0xCAFE)
	}

	@Test("DD/FD ignored-prefix chains preserve target opcode behavior and account for prefix cycles")
	func ignoredPrefixChainsBehaveLikeHardware() throws {
		struct Vector {
			let program: [UInt8]
			let expectedCycles: Int
			let expectedPC: UInt16
			let expectedIX: UInt16
			let expectedIY: UInt16
			let halted: Bool
		}

		let vectors: [Vector] = [
			.init(
				program: [0xDD, 0xDD, 0x21, 0x34, 0x12], // DD (ignored), DD LD IX,nn
				expectedCycles: 18,
				expectedPC: 0x0005,
				expectedIX: 0x1234,
				expectedIY: 0x0000,
				halted: false
			),
			.init(
				program: [0xDD, 0xFD, 0x21, 0x78, 0x56], // DD (ignored), FD LD IY,nn
				expectedCycles: 18,
				expectedPC: 0x0005,
				expectedIX: 0x0000,
				expectedIY: 0x5678,
				halted: false
			),
			.init(
				program: [0xDD, 0xED, 0x44], // DD (ignored), ED 44 (NEG)
				expectedCycles: 12,
				expectedPC: 0x0003,
				expectedIX: 0x0000,
				expectedIY: 0x0000,
				halted: false
			),
			.init(
				program: [0xFD, 0xDD, 0x21, 0xAB, 0x89], // FD (ignored), DD LD IX,nn
				expectedCycles: 18,
				expectedPC: 0x0005,
				expectedIX: 0x89AB,
				expectedIY: 0x0000,
				halted: false
			),
			.init(
				program: [0xDD, 0x76], // DD HALT
				expectedCycles: 8,
				expectedPC: 0x0001, // HALT keeps PC on itself
				expectedIX: 0x0000,
				expectedIY: 0x0000,
				halted: true
			),
			.init(
				program: [0xFD, 0x76], // FD HALT
				expectedCycles: 8,
				expectedPC: 0x0001, // HALT keeps PC on itself
				expectedIX: 0x0000,
				expectedIY: 0x0000,
				halted: true
			)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: vector.program)
			vm.cpu.a = 0x22

			let cycles = vm.step()

			#expect(cycles == vector.expectedCycles, "vector \(index) cycles mismatch")
			#expect(vm.cpu.pc == vector.expectedPC, "vector \(index) PC mismatch")
			#expect(vm.cpu.ix == vector.expectedIX, "vector \(index) IX mismatch")
			#expect(vm.cpu.iy == vector.expectedIY, "vector \(index) IY mismatch")
			#expect(vm.cpu.isHalted == vector.halted, "vector \(index) HALT mismatch")
		}
	}

	@Test("DD/FD indexed ALU and compare instructions set flags correctly")
	func indexedALUAndCompareInstructionsSetFlagsCorrectly() throws {
		struct Vector {
			let program: [UInt8]
			let expectedCycles: Int
			let expectedPC: UInt16
			let expectedA: UInt8
			let expectedFlags: UInt8
			let expectedIX: UInt16
			let expectedIY: UInt16
			let configure: (inout StepMachine) -> Void
		}

		let vectors: [Vector] = [
			.init(
				program: [0xDD, 0x84], // ADD A,IXH
				expectedCycles: 8,
				expectedPC: 0x0002,
				expectedA: 0x80,
				expectedFlags: 0x94,
				expectedIX: 0x0100,
				expectedIY: 0x0000,
				configure: { vm in
					vm.cpu.a = 0x7F
					vm.cpu.ix = 0x0100
					vm.cpu.iy = 0x0000
					vm.cpu.f = 0x00
				}
			),
			.init(
				program: [0xDD, 0x8E, 0xFE], // ADC A,(IX-2)
				expectedCycles: 19,
				expectedPC: 0x0003,
				expectedA: 0x00,
				expectedFlags: 0x51,
				expectedIX: 0x2202,
				expectedIY: 0x0000,
				configure: { vm in
					vm.cpu.a = 0xFF
					vm.cpu.ix = 0x2202
					vm.cpu.iy = 0x0000
					vm.cpu.f = 0x01 // carry set
					vm.write(0x2200, 0x00)
				}
			),
			.init(
				program: [0xDD, 0xBE, 0x01], // CP (IX+1)
				expectedCycles: 19,
				expectedPC: 0x0003,
				expectedA: 0x10,
				expectedFlags: 0xBB,
				expectedIX: 0x3000,
				expectedIY: 0x0000,
				configure: { vm in
					vm.cpu.a = 0x10
					vm.cpu.ix = 0x3000
					vm.cpu.iy = 0x0000
					vm.cpu.f = 0x00
					vm.write(0x3001, 0x28)
				}
			),
			.init(
				program: [0xFD, 0x9D], // SBC A,IYL
				expectedCycles: 8,
				expectedPC: 0x0002,
				expectedA: 0xFE,
				expectedFlags: 0xBB,
				expectedIX: 0x0000,
				expectedIY: 0x4401,
				configure: { vm in
					vm.cpu.a = 0x00
					vm.cpu.ix = 0x0000
					vm.cpu.iy = 0x4401
					vm.cpu.f = 0x01 // carry set
				}
			),
			.init(
				program: [0xFD, 0xBE, 0xFF], // CP (IY-1)
				expectedCycles: 19,
				expectedPC: 0x0003,
				expectedA: 0x10,
				expectedFlags: 0x93,
				expectedIX: 0x0000,
				expectedIY: 0x4501,
				configure: { vm in
					vm.cpu.a = 0x10
					vm.cpu.ix = 0x0000
					vm.cpu.iy = 0x4501
					vm.cpu.f = 0x00
					vm.write(0x4500, 0x11)
				}
			)
		]

		for (index, vector) in vectors.enumerated() {
			var vm = StepMachine(program: vector.program)
			vector.configure(&vm)

			let cycles = vm.step()

			#expect(cycles == vector.expectedCycles, "vector \(index) cycles mismatch")
			#expect(vm.cpu.pc == vector.expectedPC, "vector \(index) PC mismatch")
			#expect(vm.cpu.a == vector.expectedA, "vector \(index) A mismatch")
			#expect(vm.cpu.f == vector.expectedFlags, "vector \(index) F mismatch")
			#expect(vm.cpu.ix == vector.expectedIX, "vector \(index) IX mismatch")
			#expect(vm.cpu.iy == vector.expectedIY, "vector \(index) IY mismatch")
		}
	}

	@Test("Primary opcode table single-steps")
	func primaryOpcodeTableSingleSteps() throws {
		for byte in UInt8.min...UInt8.max {
			stepCompletes(
				program: [byte, 0x00, 0x00, 0x00],
				context: String(format: "primary opcode 0x%02X", byte)
			)
		}
	}

	@Test("ED opcode table single-steps")
	func edOpcodeTableSingleSteps() throws {
		for byte in UInt8.min...UInt8.max {
			stepCompletes(
				program: [0xED, byte, 0x00, 0x00],
				context: String(format: "ED opcode 0x%02X", byte)
			)
		}
	}

	@Test("CB opcode table single-steps")
	func cbOpcodeTableSingleSteps() throws {
		for byte in UInt8.min...UInt8.max {
			stepCompletes(
				program: [0xCB, byte, 0x00, 0x00],
				configure: { vm in
					vm.cpu.hl = 0x4000
				},
				context: String(format: "CB opcode 0x%02X", byte)
			)
		}
	}

	@Test("DD/FD opcode tables single-step")
	func ddAndFdOpcodeTablesSingleStep() throws {
		for byte in UInt8.min...UInt8.max {
			stepCompletes(
				program: [0xDD, byte, 0x00, 0x00],
				configure: { vm in
					vm.cpu.ix = 0x4000
				},
				context: String(format: "DD opcode 0x%02X", byte)
			)

			stepCompletes(
				program: [0xFD, byte, 0x00, 0x00],
				configure: { vm in
					vm.cpu.iy = 0x4000
				},
				context: String(format: "FD opcode 0x%02X", byte)
			)
		}
	}

	@Test("DDCB/FDCB opcode tables single-step")
	func ddcbAndFdcbOpcodeTablesSingleStep() throws {
		for byte in UInt8.min...UInt8.max {
			stepCompletes(
				program: [0xDD, 0xCB, 0x01, byte],
				configure: { vm in
					vm.cpu.ix = 0x4000
				},
				context: String(format: "DDCB opcode 0x%02X", byte)
			)

			stepCompletes(
				program: [0xFD, 0xCB, 0x01, byte],
				configure: { vm in
					vm.cpu.iy = 0x4000
				},
				context: String(format: "FDCB opcode 0x%02X", byte)
			)
		}
	}

	@Test("ED unknown opcode bytes execute as 8-cycle NOPs")
	func edUnknownOpcodesBehaveAsNoOperation() throws {
		let startAddress: UInt16 = 0x8200
		var validatedCount = 0

		for byte in UInt8.min...UInt8.max where isUnknownEDOpcode(byte) {
			validatedCount += 1
			var vm = StepMachine(program: [])
			configureBaselineStateForOpcodeComparison(&vm)
			loadProgram([0xED, byte, 0x12, 0x34], at: startAddress, into: &vm)

			let beforeState = vm.cpu
			let beforeMemoryDigest = memoryDigest(in: vm, excluding: Int(startAddress)..<(Int(startAddress) + 4))
			let cycles = vm.step()
			let afterState = vm.cpu
			let afterMemoryDigest = memoryDigest(in: vm, excluding: Int(startAddress)..<(Int(startAddress) + 4))

			let context = String(format: "ED unknown 0x%02X", byte)
			#expect(cycles == 8, "\(context) cycles mismatch")
			#expect(afterState.pc == beforeState.pc &+ 2, "\(context) PC mismatch")
			#expect(afterState.r == refreshRegisterValue(beforeState.r, incrementedBy: 2), "\(context) refresh register mismatch")
			#expect(afterState.a == beforeState.a, "\(context) A changed")
			#expect(afterState.f == beforeState.f, "\(context) F changed")
			#expect(afterState.bc == beforeState.bc, "\(context) BC changed")
			#expect(afterState.de == beforeState.de, "\(context) DE changed")
			#expect(afterState.hl == beforeState.hl, "\(context) HL changed")
			#expect(afterState.ix == beforeState.ix, "\(context) IX changed")
			#expect(afterState.iy == beforeState.iy, "\(context) IY changed")
			#expect(afterState.sp == beforeState.sp, "\(context) SP changed")
			#expect(afterState.i == beforeState.i, "\(context) I changed")
			#expect(afterState.interruptMode == beforeState.interruptMode, "\(context) interrupt mode changed")
			#expect(afterState.iff1 == beforeState.iff1, "\(context) IFF1 changed")
			#expect(afterState.iff2 == beforeState.iff2, "\(context) IFF2 changed")
			#expect(afterState.isAfterEI == beforeState.isAfterEI, "\(context) EI defer window changed")
			#expect(afterState.isHalted == beforeState.isHalted, "\(context) HALT changed")
			#expect(afterState.interruptLine == beforeState.interruptLine, "\(context) pending interrupt changed")
			#expect(afterMemoryDigest == beforeMemoryDigest, "\(context) memory changed")
		}

		#expect(validatedCount > 0, "Expected at least one unknown ED opcode")
	}

	@Test("DD/FD unknown opcode bytes match base opcode behavior with prefix cycle penalty")
	func ddFdUnknownPrefixFallbackMatchesBaseOpcodeExecution() throws {
		struct PrefixVector {
			let prefix: UInt8
			let name: String
			let isUnknown: (UInt8) -> Bool
		}

		let startAddress: UInt16 = 0x8400
		let prefixes: [PrefixVector] = [
			.init(prefix: 0xDD, name: "DD", isUnknown: isUnknownIXOpcode),
			.init(prefix: 0xFD, name: "FD", isUnknown: isUnknownIYOpcode)
		]

		for prefix in prefixes {
			var validatedCount = 0
			for byte in UInt8.min...UInt8.max where prefix.isUnknown(byte) {
				validatedCount += 1

				var prefixedVM = StepMachine(program: [])
				var baseVM = StepMachine(program: [])
				configureBaselineStateForOpcodeComparison(&prefixedVM)
				configureBaselineStateForOpcodeComparison(&baseVM)
				loadProgram([prefix.prefix, byte, 0x12, 0x34, 0x56], at: startAddress, into: &prefixedVM)
				loadProgram([prefix.prefix, byte, 0x12, 0x34, 0x56], at: startAddress, into: &baseVM)
				baseVM.cpu.pc = startAddress &+ 1

				let prefixedCycles = prefixedVM.step()
				let baseCycles = baseVM.step()
				let prefixedState = prefixedVM.cpu
				let baseState = baseVM.cpu
				let prefixedMemoryDigest = memoryDigest(in: prefixedVM, excluding: 0..<0)
				let baseMemoryDigest = memoryDigest(in: baseVM, excluding: 0..<0)

				let context = String(format: "%@ unknown 0x%02X", prefix.name, byte)
				#expect(prefixedCycles == baseCycles + 4, "\(context) cycle penalty mismatch")
				#expect(prefixedState.pc == baseState.pc, "\(context) PC mismatch")
				#expect(prefixedState.a == baseState.a, "\(context) A mismatch")
				#expect(prefixedState.f == baseState.f, "\(context) F mismatch")
				#expect(prefixedState.bc == baseState.bc, "\(context) BC mismatch")
				#expect(prefixedState.de == baseState.de, "\(context) DE mismatch")
				#expect(prefixedState.hl == baseState.hl, "\(context) HL mismatch")
				#expect(prefixedState.ix == baseState.ix, "\(context) IX mismatch")
				#expect(prefixedState.iy == baseState.iy, "\(context) IY mismatch")
				#expect(prefixedState.sp == baseState.sp, "\(context) SP mismatch")
				#expect(prefixedState.i == baseState.i, "\(context) I mismatch")
				#expect(prefixedState.interruptMode == baseState.interruptMode, "\(context) interrupt mode mismatch")
				#expect(prefixedState.iff1 == baseState.iff1, "\(context) IFF1 mismatch")
				#expect(prefixedState.iff2 == baseState.iff2, "\(context) IFF2 mismatch")
				#expect(prefixedState.isAfterEI == baseState.isAfterEI, "\(context) EI defer window mismatch")
				#expect(prefixedState.isHalted == baseState.isHalted, "\(context) HALT mismatch")
				#expect(prefixedState.interruptLine == baseState.interruptLine, "\(context) pending interrupt mismatch")
				#expect(prefixedMemoryDigest == baseMemoryDigest, "\(context) memory mismatch")
			}

			#expect(validatedCount > 0, "\(prefix.name) unknown opcode set should not be empty")
		}
	}

// Expects one step of `program` to take at least 4 T-states.
//
// - Parameters:
//   - program: The bytes at 0000h.
//   - configure: Sets up the machine before the step.
//   - context: What the step is, for the failure message.
//
	private func stepCompletes(
		program: [UInt8],
		configure: ((inout StepMachine) -> Void)? = nil,
		context: String
	) {
		var vm = StepMachine(program: program)
		vm.cpu.sp = 0xFFFE
		configure?(&vm)

		let cycles = vm.step()

		#expect(cycles >= 4, "\(context) took \(cycles) T-states")
	}

// The 8-bit registers in opcode field order: B, C, D, E, H, L, 0 for
// `(HL)`, A.
//
// - Parameters:
//   - vm: The machine.
//
// - Returns: The eight values.
//
	private func snapshotPrimaryRegisters(in vm: StepMachine) -> [UInt8] {
		[
			vm.cpu.b,
			vm.cpu.c,
			vm.cpu.d,
			vm.cpu.e,
			vm.cpu.h,
			vm.cpu.l,
			0x00,
			vm.cpu.a
		]
	}

// The 8-bit register an opcode field names, or 0 for `(HL)`.
//
// - Parameters:
//   - code: The register field.
//   - vm: The machine.
//
// - Returns: The register's value.
//
	private func primaryRegister(code: UInt8, in vm: StepMachine) -> UInt8 {
		switch code {
			case 0x00: return vm.cpu.b
			case 0x01: return vm.cpu.c
			case 0x02: return vm.cpu.d
			case 0x03: return vm.cpu.e
			case 0x04: return vm.cpu.h
			case 0x05: return vm.cpu.l
			case 0x07: return vm.cpu.a
			default: return 0x00
		}
	}

// Sets the 8-bit register an opcode field names. `(HL)` is ignored.
//
// - Parameters:
//   - code: The register field.
//   - value: The new value.
//   - vm: The machine.
//
	private func setPrimaryRegister(code: UInt8, value: UInt8, in vm: inout StepMachine) {
		switch code {
			case 0x00: vm.cpu.b = value
			case 0x01: vm.cpu.c = value
			case 0x02: vm.cpu.d = value
			case 0x03: vm.cpu.e = value
			case 0x04: vm.cpu.h = value
			case 0x05: vm.cpu.l = value
			case 0x07: vm.cpu.a = value
			default: break
		}
	}

// The T-states a `CB` opcode takes: shifts, `BIT`, then `RES` and `SET`,
// each longer on `(HL)`.
//
// - Parameters:
//   - group: The opcode's top two bits.
//   - z: The operand field: 6 is `(HL)`.
//
// - Returns: The T-states.
//
	private func expectedCyclesForCBOpcode(group: UInt8, z: UInt8) -> Int {
		switch group {
			case 0x00:
				return z == 0x06 ? 15 : 8
			case 0x01:
				return z == 0x06 ? 12 : 8
			case 0x02, 0x03:
				return z == 0x06 ? 15 : 8
			default:
				return 0
		}
	}

// The result and flags a `DD CB` or `FD CB` shift, `RES` or `SET` should
// give, worked out independently of the CPU.
//
// - Parameters:
//   - opcodeByte: The opcode after the displacement.
//   - source: The byte at `(IX+d)`.
//   - carryIn: The carry before.
//   - initialFlags: F before, which `RES` and `SET` leave alone.
//
// - Returns: The result and F after.
//
	private func expectedIndexedBitResult(opcodeByte: UInt8, source: UInt8, carryIn: Bool, initialFlags: UInt8) -> (result: UInt8, flags: UInt8) {
		let group = opcodeByte >> 6
		let y = (opcodeByte >> 3) & 0x07

		switch group {
			case 0x00:
				let carryOut: Bool
				let result: UInt8
				switch y {
					case 0x00:
						carryOut = (source & 0x80) != 0
						result = (source &<< 1) | (carryOut ? 0x01 : 0x00)
					case 0x01:
						carryOut = (source & 0x01) != 0
						result = (source &>> 1) | (carryOut ? 0x80 : 0x00)
					case 0x02:
						carryOut = (source & 0x80) != 0
						result = (source &<< 1) | (carryIn ? 0x01 : 0x00)
					case 0x03:
						carryOut = (source & 0x01) != 0
						result = (source &>> 1) | (carryIn ? 0x80 : 0x00)
					case 0x04:
						carryOut = (source & 0x80) != 0
						result = source &<< 1
					case 0x05:
						carryOut = (source & 0x01) != 0
						result = (source &>> 1) | (source & 0x80)
					case 0x06:
						carryOut = (source & 0x80) != 0
						result = (source &<< 1) | 0x01
					default:
						carryOut = (source & 0x01) != 0
						result = source &>> 1
				}

				var flags: UInt8 = 0x00
				if (result & 0x80) != 0 { flags |= Flag.sign }
				if result == 0 { flags |= Flag.zero }
				if (result & 0x20) != 0 { flags |= Flag.bit5 }
				if (result & 0x08) != 0 { flags |= Flag.bit3 }
				if result.nonzeroBitCount.isMultiple(of: 2) { flags |= Flag.parityOverflow }
				if carryOut { flags |= Flag.carry }
				return (result, flags)

			case 0x02:
				let bitMask = UInt8(1 << y)
				return (source & ~bitMask, initialFlags)

			case 0x03:
				let bitMask = UInt8(1 << y)
				return (source | bitMask, initialFlags)

			default:
				return (source, initialFlags)
		}
	}

// The flags `BIT` should give. Bits 3 and 5 come from
// `undocumentedSource`, which differs by addressing mode.
//
// - Parameters:
//   - bit: The bit tested.
//   - source: The byte tested.
//   - undocumentedSource: Where bits 3 and 5 come from.
//   - initialFlags: F before, whose carry is kept.
//
// - Returns: F after.
//
	private func expectedBitFlags(bit: UInt8, source: UInt8, undocumentedSource: UInt8, initialFlags: UInt8) -> UInt8 {
		let bitMask = UInt8(1 << bit)
		let bitIsSet = (source & bitMask) != 0
		let preservedCarry = initialFlags & Flag.carry

		var flags = preservedCarry
		if bit == 7 && bitIsSet { flags |= Flag.sign }
		if !bitIsSet { flags |= Flag.zero }
		if (undocumentedSource & 0x20) != 0 { flags |= Flag.bit5 }
		flags |= Flag.halfCarry
		if (undocumentedSource & 0x08) != 0 { flags |= Flag.bit3 }
		if !bitIsSet { flags |= Flag.parityOverflow }
		return flags
	}

// Sets every register, and the memory they point at, to distinct values,
// so a comparison shows what an opcode changed.
//
// - Parameters:
//   - vm: The machine.
//
	private func configureBaselineStateForOpcodeComparison(_ vm: inout StepMachine) {
		vm.cpu.a = 0x81
		vm.cpu.f = 0xA5
		vm.cpu.b = 0x22
		vm.cpu.c = 0x43
		vm.cpu.d = 0x64
		vm.cpu.e = 0x85
		vm.cpu.h = 0xA6
		vm.cpu.l = 0xC7
		vm.cpu.i = 0x3D
		vm.cpu.r = 0x7E
		vm.cpu.sp = 0x9100
		vm.cpu.ix = 0x2345
		vm.cpu.iy = 0x6789
		vm.cpu.interruptMode = 2
		vm.cpu.iff1 = true
		vm.cpu.iff2 = true
		vm.cpu.isHalted = false
		vm.writeWord(UInt16(0xBEEF), at: 0x9100)
		vm.write(0xA6C7, 0x5A)
		vm.write(0x2243, 0xC3)
		vm.write(0x6485, 0x9C)
	}

// Puts bytes at an address and points the PC at them.
//
// - Parameters:
//   - bytes: The bytes.
//   - startAddress: Where they go.
//   - vm: The machine.
//
	private func loadProgram(_ bytes: [UInt8], at startAddress: UInt16, into vm: inout StepMachine) {
		for (index, byte) in bytes.enumerated() {
			vm.write(startAddress &+ UInt16(index), byte)
		}
		vm.cpu.pc = startAddress
	}

// A hash of memory outside a range, to check nothing else was written.
//
// - Parameters:
//   - vm: The machine.
//   - excludedRange: The addresses to leave out.
//
// - Returns: The hash.
//
	private func memoryDigest(in vm: StepMachine, excluding excludedRange: Range<Int>) -> UInt64 {
		var hash: UInt64 = 0xcbf29ce484222325
		for rawAddress in 0...Int(UInt16.max) {
			if excludedRange.contains(rawAddress) {
				continue
			}
			hash ^= UInt64(vm.read(UInt16(rawAddress)))
			hash &*= 0x100000001b3
		}
		return hash
	}

// R after `count` M1 cycles: the low 7 bits count, bit 7 stays.
//
// - Parameters:
//   - value: R before.
//   - count: The M1 cycles.
//
// - Returns: R after.
//
	private func refreshRegisterValue(_ value: UInt8, incrementedBy count: Int) -> UInt8 {
		var current = value
		for _ in 0..<max(count, 0) {
			let incremented = (current &+ 1) & 0x7F
			current = (current & 0x80) | incremented
		}
		return current
	}

// Whether `ED` then `byte` decodes as unknown.
//
// - Parameters:
//   - byte: The opcode after the prefix.
//
// - Returns: Whether it is unknown.
//
	private func isUnknownEDOpcode(_ byte: UInt8) -> Bool {
		var offset = 0
		let opcode = ExtendedOpcode(from: OpcodeWindow(byte, 0x00, 0x00, 0x00), offset: &offset)
		if case .unknown(let unknownByte) = opcode {
			return unknownByte == byte
		}
		return false
	}

// Whether `DD` then `byte` decodes as unknown.
//
// - Parameters:
//   - byte: The opcode after the prefix.
//
// - Returns: Whether it is unknown.
//
	private func isUnknownIXOpcode(_ byte: UInt8) -> Bool {
		var offset = 0
		let opcode = IXOpcode(from: OpcodeWindow(byte, 0x00, 0x00, 0x00), offset: &offset)
		if case .unknown(let unknownByte) = opcode {
			return unknownByte == byte
		}
		return false
	}

// Whether `FD` then `byte` decodes as unknown.
//
// - Parameters:
//   - byte: The opcode after the prefix.
//
// - Returns: Whether it is unknown.
//
	private func isUnknownIYOpcode(_ byte: UInt8) -> Bool {
		var offset = 0
		let opcode = IYOpcode(from: OpcodeWindow(byte, 0x00, 0x00, 0x00), offset: &offset)
		if case .unknown(let unknownByte) = opcode {
			return unknownByte == byte
		}
		return false
	}
}
