//
//  StepAndProgramTests.swift
//  Z80Tests
//
//  Created by Codex on 2026-03-30.
//

import EmulatorKit
import Foundation
import Testing
@testable import Z80

private struct TestMemoryBus: Z80CompatibleMemoryBus {
	private var data: [UInt8]

	init(_ bytes: [UInt8]) {
		let count = max(65_536, bytes.count)
		self.data = Array(repeating: 0x00, count: count)
		for (index, byte) in bytes.enumerated() {
			self.data[index] = byte
		}
	}

	func read(_ address: UInt16) -> UInt8 {
		data[Int(address)]
	}

	mutating func write(_ address: UInt16, _ value: UInt8) {
		data[Int(address)] = value
	}

	mutating func reset() {
		data = Array(repeating: 0x00, count: data.count)
	}
}

private struct TestIOBus: Z80CompatibleIOBus {
	private var ports: [UInt8] = Array(repeating: 0x00, count: 65_536)

	func read(_ address: UInt16) -> UInt8 {
		ports[Int(address)]
	}

	mutating func write(_ address: UInt16, _ value: UInt8) {
		ports[Int(address)] = value
	}

	mutating func reset() {
		ports = Array(repeating: 0x00, count: ports.count)
	}
}

private final class TestVirtualMachine: Z80CompatibleVirtualMachine {
	let processor: Z80
	var memory: any Z80CompatibleMemoryBus
	var ports: any Z80CompatibleIOBus

	init(program: [UInt8]) {
		self.processor = Z80()
		self.memory = TestMemoryBus(program)
		self.ports = TestIOBus()
	}

	func reset() {
		processor.reset()
		memory.reset()
		ports.reset()
	}
}

@Suite("Execution and Program")
struct StepAndProgramTests {
	@Test("Single NOP instruction advances PC and returns cycles")
	func singleNOPInstructionAdvancesPCAndReturnsCycles() throws {
		let vm = TestVirtualMachine(program: [0x00])
		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 4)
		#expect(vm.processor.registers.PC.value == 0x0001)
	}

	@Test("Refresh register increments on instruction fetch and is observable via LD A,R")
	func refreshRegisterIncrementsDuringInstructionFetch() throws {
		let vm = TestVirtualMachine(program: [
			0x00,       // NOP
			0xED, 0x5F  // LD A,R
		])

		_ = try vm.processor.step(using: vm)
		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 9)
		#expect(vm.processor.registers.R.value == 0x03)
		#expect(vm.processor.registers.A.value == 0x03)
	}

	@Test("Refresh register increments while halted")
	func refreshRegisterIncrementsWhileHalted() throws {
		let vm = TestVirtualMachine(program: [
			0x76 // HALT
		])

		_ = try vm.processor.step(using: vm) // enter HALT
		let refreshAfterHaltOpcode = vm.processor.registers.R.value
		let haltCycles = try vm.processor.step(using: vm) // HALT wait cycle

		#expect(refreshAfterHaltOpcode == 0x01)
		#expect(haltCycles == 4)
		#expect(vm.processor.registers.R.value == 0x02)
	}

	@Test("LD BC,nn writes immediate value and advances program counter")
	func ldBCImmediateWritesRegister() throws {
		let vm = TestVirtualMachine(program: [0x01, 0x34, 0x12]) // LD BC,1234h
		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 10)
		#expect(vm.processor.registers.BC.value == 0x1234)
		#expect(vm.processor.registers.PC.value == 0x0003)
	}

	@Test("DJNZ with zero displacement does not jump when B reaches zero")
	func djnzZeroDisplacementDoesNotJumpWhenBReachesZero() throws {
		let vm = TestVirtualMachine(program: [0x10, 0x00]) // DJNZ +0
		vm.processor.registers.B.value = 1

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 8)
		#expect(vm.processor.registers.B.value == 0)
		#expect(vm.processor.registers.PC.value == 0x0002)
	}

	@Test("Unknown ED opcode variant executes as NOP")
	func unknownEDOpcodeVariantExecutesAsNOP() throws {
		let vm = TestVirtualMachine(program: [0x00])
		let pcBefore = vm.processor.registers.PC.value
		let cycles = try ExtendedOpcode.unknown(byte: 0xFF).execute(using: vm)

		#expect(cycles == 8)
		#expect(vm.processor.registers.PC.value == pcBefore)
	}

	@Test("LD A,R updates documented flags and preserves carry")
	func ldARUpdatesFlagsAndPreservesCarry() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.R.value = 0x28
		vm.processor.registers.F[.carry] = true
		vm.processor.maskableInterruptsShadowEnabled = true

		let cycles = try ExtendedOpcode.LD_A_R.execute(using: vm)

		#expect(cycles == 9)
		#expect(vm.processor.registers.A.value == 0x28)
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
		#expect(vm.processor.registers.F[.parityOverflow])
		#expect(vm.processor.registers.F[.carry])
		#expect(!vm.processor.registers.F[.halfCarry])
		#expect(!vm.processor.registers.F[.addSubtract])
	}

	@Test("LD A,I updates documented flags and preserves carry")
	func ldAIUpdatesFlagsAndPreservesCarry() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.I.value = 0x00
		vm.processor.registers.F[.carry] = true
		vm.processor.maskableInterruptsShadowEnabled = false

		let cycles = try ExtendedOpcode.LD_A_I.execute(using: vm)

		#expect(cycles == 9)
		#expect(vm.processor.registers.A.value == 0x00)
		#expect(vm.processor.registers.F[.zero])
		#expect(!vm.processor.registers.F[.parityOverflow])
		#expect(vm.processor.registers.F[.carry])
		#expect(!vm.processor.registers.F[.halfCarry])
		#expect(!vm.processor.registers.F[.addSubtract])
	}

	@Test("LD I,A matches hardware vectors (subset)")
	func ldIAHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 47.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, initialI: UInt8, initialR: UInt8, finalI: UInt8, finalR: UInt8, finalF: UInt8)] = [
			(0x2317, 0x2319, 0x11, 0xD3, 0x03, 0x18, 0x11, 0x1A, 0xD3),
			(0x75F6, 0x75F8, 0x89, 0xBF, 0x3D, 0x4F, 0x89, 0x51, 0xBF),
			(0x3E70, 0x3E72, 0x71, 0x66, 0xDD, 0x0D, 0x71, 0x0F, 0x66),
			(0x5CE5, 0x5CE7, 0x84, 0x00, 0x16, 0x27, 0x84, 0x29, 0x00)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x47) // LD I,A
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.I.value = vector.initialI
			vm.processor.registers.R.value = vector.initialR

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 9, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.I.value == vector.finalI, "vector \(index) I mismatch")
			#expect(vm.processor.registers.R.value == vector.finalR, "vector \(index) R mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD R,A matches hardware vectors (subset)")
	func ldRAHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4f.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, initialI: UInt8, initialR: UInt8, finalI: UInt8, finalR: UInt8, finalF: UInt8)] = [
			(0x8256, 0x8258, 0x0B, 0xE3, 0xF7, 0x3E, 0xF7, 0x0B, 0xE3),
			(0x4417, 0x4419, 0x81, 0x84, 0xA9, 0x69, 0xA9, 0x81, 0x84),
			(0x081C, 0x081E, 0xC4, 0x7B, 0xE6, 0x7A, 0xE6, 0xC4, 0x7B),
			(0xA32A, 0xA32C, 0x15, 0x68, 0x35, 0x0B, 0x35, 0x15, 0x68)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x4F) // LD R,A
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.I.value = vector.initialI
			vm.processor.registers.R.value = vector.initialR

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 9, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.I.value == vector.finalI, "vector \(index) I mismatch")
			#expect(vm.processor.registers.R.value == vector.finalR, "vector \(index) R mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 0 matches hardware vectors (subset)")
	func im0MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 46.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0xF898, 0xF89A, 0x2E, 0, 0x2E, 0),
			(0x6C64, 0x6C66, 0xBA, 2, 0xBA, 0),
			(0x95EA, 0x95EC, 0xA4, 0, 0xA4, 0),
			(0x3E07, 0x3E09, 0xE8, 1, 0xE8, 0)
		]

		func mode(_ raw: Int) -> Z80.InterruptMode {
			switch raw {
				case 0: return .mode0
				case 1: return .mode1
				default: return .mode2
			}
		}

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x46) // IM 0
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.interruptMode = mode(vector.initialIM)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 1 matches hardware vectors (subset)")
	func im1MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 56.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0x8163, 0x8165, 0x92, 0, 0x92, 1),
			(0xD8AF, 0xD8B1, 0x2F, 2, 0x2F, 1),
			(0xDD47, 0xDD49, 0x4B, 0, 0x4B, 1),
			(0x42B3, 0x42B5, 0x39, 0, 0x39, 1)
		]

		func mode(_ raw: Int) -> Z80.InterruptMode {
			switch raw {
				case 0: return .mode0
				case 1: return .mode1
				default: return .mode2
			}
		}

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x56) // IM 1
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.interruptMode = mode(vector.initialIM)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IM 2 matches hardware vectors (subset)")
	func im2MatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5e.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialIM: Int, finalF: UInt8, finalIM: Int)] = [
			(0x046C, 0x046E, 0x2B, 2, 0x2B, 2),
			(0xF292, 0xF294, 0x8F, 2, 0x8F, 2),
			(0xE239, 0xE23B, 0xE8, 1, 0xE8, 2),
			(0xF7C7, 0xF7C9, 0x21, 2, 0x21, 2)
		]

		func mode(_ raw: Int) -> Z80.InterruptMode {
			switch raw {
				case 0: return .mode0
				case 1: return .mode1
				default: return .mode2
			}
		}

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x5E) // IM 2
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.interruptMode = mode(vector.initialIM)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.interruptMode == mode(vector.finalIM), "vector \(index) IM mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN B,(C) matches hardware vectors (subset)")
	func inBPortCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 40.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, finalF: UInt8, inputValue: UInt8, finalC: UInt8)] = [
			(0x3F78, 0x3F7A, 0xBC, 0x4381, 0x84, 0xD2, 0x81),
			(0xF54A, 0xF54C, 0x38, 0x7809, 0x0C, 0x5C, 0x09),
			(0xB139, 0xB13B, 0x68, 0xB5DA, 0xA8, 0xEF, 0xDA),
			(0x5CE3, 0x5CE5, 0x9C, 0x86BD, 0x84, 0x90, 0xBD)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x40) // IN B,(C)
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.portAddress
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.B.value == vector.inputValue, "vector \(index) B mismatch")
			#expect(vm.processor.registers.C.value == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUT (C),B matches hardware vectors (subset)")
	func outCPortBMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 41.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, finalF: UInt8, finalB: UInt8, finalC: UInt8)] = [
			(0x3BE3, 0x3BE5, 0x4B, 0x981C, 0x4B, 0x98, 0x1C),
			(0x4490, 0x4492, 0x52, 0x37DE, 0x52, 0x37, 0xDE),
			(0xBEA7, 0xBEA9, 0xFD, 0x863B, 0xFD, 0x86, 0x3B),
			(0x37F7, 0x37F9, 0xEF, 0x0F25, 0xEF, 0x0F, 0x25)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x41) // OUT (C),B
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.portAddress

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.finalB, "vector \(index) port write mismatch")
			#expect(vm.processor.registers.B.value == vector.finalB, "vector \(index) B mismatch")
			#expect(vm.processor.registers.C.value == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN A,(C) matches hardware vectors (subset)")
	func inAPortCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 78.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, initialA: UInt8, finalF: UInt8, inputValue: UInt8, finalC: UInt8)] = [
			(0x9A7D, 0x9A7F, 0xEC, 0x10DE, 0x8D, 0x00, 0x43, 0xDE),
			(0x95B1, 0x95B3, 0x74, 0x10FE, 0xFA, 0x88, 0x8C, 0xFE),
			(0x5147, 0x5149, 0x07, 0x8C70, 0x84, 0x81, 0xC4, 0x70),
			(0x4E99, 0x4E9B, 0x7A, 0xBB41, 0x52, 0x20, 0x31, 0x41)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x78) // IN A,(C)
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.portAddress
			vm.processor.registers.A.value = vector.initialA
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.A.value == vector.inputValue, "vector \(index) A mismatch")
			#expect(vm.processor.registers.C.value == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUT (C),A matches hardware vectors (subset)")
	func outCPortAMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 79.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, portAddress: UInt16, initialA: UInt8, finalF: UInt8, finalA: UInt8, finalC: UInt8)] = [
			(0x600B, 0x600D, 0x21, 0xB209, 0x96, 0x21, 0x96, 0x09),
			(0x5017, 0x5019, 0x74, 0x185B, 0xAB, 0x74, 0xAB, 0x5B),
			(0x9777, 0x9779, 0xE3, 0xB04A, 0x1E, 0xE3, 0x1E, 0x4A),
			(0xAA98, 0xAA9A, 0xDF, 0xEAAE, 0x01, 0xDF, 0x01, 0xAE)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x79) // OUT (C),A
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.portAddress
			vm.processor.registers.A.value = vector.initialA

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 12, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.finalA, "vector \(index) port write mismatch")
			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.C.value == vector.finalC, "vector \(index) C mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IN register variants read BC port and update flags")
	func inRegisterVariantsReadPortAndUpdateFlags() throws {
		typealias RegisterRead = (Z80) -> UInt8
		let variants: [(opcode: ExtendedOpcode, read: RegisterRead)] = [
			(.IN_B_$C, { $0.registers.B.value }),
			(.IN_C_$C, { $0.registers.C.value }),
			(.IN_D_$C, { $0.registers.D.value }),
			(.IN_E_$C, { $0.registers.E.value }),
			(.IN_H_$C, { $0.registers.H.value }),
			(.IN_L_$C, { $0.registers.L.value }),
			(.IN_A_$C, { $0.registers.A.value })
		]

		for (index, variant) in variants.enumerated() {
			let vm = TestVirtualMachine(program: [0x00])
			vm.processor.registers.B.value = 0x12
			vm.processor.registers.C.value = 0x34
			vm.processor.registers.F = Flags(rawValue: 0x00)
			vm.processor.registers.F[.carry] = true
			vm.ports.write(0x1234, 0x00)

			let cycles = try variant.opcode.execute(using: vm)

			#expect(cycles == 12, "variant \(index) cycles mismatch")
			#expect(variant.read(vm.processor) == 0x00, "variant \(index) register mismatch")
			#expect(vm.processor.registers.F[.zero], "variant \(index) zero mismatch")
			#expect(vm.processor.registers.F[.parityOverflow], "variant \(index) parity mismatch")
			#expect(vm.processor.registers.F[.carry], "variant \(index) carry mismatch")
		}
	}

	@Test("IN (C) and OUT (C),r variants use BC port address")
	func inAndOutPortCVariantsUseBCAddress() throws {
		let inVM = TestVirtualMachine(program: [0x00])
		inVM.processor.registers.B.value = 0x56
		inVM.processor.registers.C.value = 0x78
		inVM.processor.registers.F = Flags(rawValue: 0x00)
		inVM.processor.registers.F[.carry] = true
		inVM.ports.write(0x5678, 0x81)

		let inCycles = try ExtendedOpcode.IN_$C.execute(using: inVM)

		#expect(inCycles == 12)
		#expect(inVM.processor.registers.B.value == 0x56)
		#expect(inVM.processor.registers.C.value == 0x78)
		#expect(inVM.processor.registers.F[.sign])
		#expect(!inVM.processor.registers.F[.zero])
		#expect(inVM.processor.registers.F[.parityOverflow])
		#expect(inVM.processor.registers.F[.carry])

		let outVariants: [(opcode: ExtendedOpcode, expected: UInt8)] = [
			(.OUT_$C_B, 0x56),
			(.OUT_$C_C, 0x78),
			(.OUT_$C_D, 0x22),
			(.OUT_$C_E, 0x33),
			(.OUT_$C_H, 0x44),
			(.OUT_$C_L, 0x55),
			(.OUT_$C_A, 0x11),
			(.OUT_$C_0, 0x00)
		]

		for (index, variant) in outVariants.enumerated() {
			let outVM = TestVirtualMachine(program: [0x00])
			outVM.processor.registers.B.value = 0x56
			outVM.processor.registers.C.value = 0x78
			outVM.processor.registers.A.value = 0x11
			outVM.processor.registers.D.value = 0x22
			outVM.processor.registers.E.value = 0x33
			outVM.processor.registers.H.value = 0x44
			outVM.processor.registers.L.value = 0x55
			outVM.processor.registers.F = Flags(rawValue: 0xA5)
			outVM.ports.write(0x5678, 0xEE)

			let cycles = try variant.opcode.execute(using: outVM)

			#expect(cycles == 12, "variant \(index) cycles mismatch")
			#expect(outVM.ports.read(0x5678) == variant.expected, "variant \(index) output mismatch")
			#expect(outVM.processor.registers.F.rawValue == 0xA5, "variant \(index) flags mismatch")
		}
	}

	@Test("SCF sets carry and sources undocumented bits from accumulator")
	func scfSetsCarryAndAccumulatorBits() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.A.value = 0x28
		vm.processor.registers.F[.halfCarry] = true
		vm.processor.registers.F[.addSubtract] = true
		vm.processor.flagsModifiedByPreviousInstruction = true

		let cycles = try Opcode.SCF.execute(using: vm)

		#expect(cycles == 4)
		#expect(vm.processor.registers.F[.carry])
		#expect(!vm.processor.registers.F[.halfCarry])
		#expect(!vm.processor.registers.F[.addSubtract])
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
	}

	@Test("CCF complements carry and copies old carry into half-carry")
	func ccfCopiesOldCarryIntoHalfCarry() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.A.value = 0x28
		vm.processor.registers.F[.carry] = true
		vm.processor.registers.F[.halfCarry] = false
		vm.processor.registers.F[.addSubtract] = true
		vm.processor.flagsModifiedByPreviousInstruction = true

		let cycles = try Opcode.CCF.execute(using: vm)

		#expect(cycles == 4)
		#expect(!vm.processor.registers.F[.carry])
		#expect(vm.processor.registers.F[.halfCarry])
		#expect(!vm.processor.registers.F[.addSubtract])
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
	}

	@Test("CCF matches hardware vectors (subset)")
	func ccfMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/3f.json.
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
			let vm = TestVirtualMachine(program: [0x00])
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.flagsModifiedByPreviousInstruction = vector.initialQ != 0

			_ = try Opcode.CCF.execute(using: vm)

			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
		}
	}

	@Test("CPL complements accumulator and updates undocumented bits from result")
	func cplUpdatesAccumulatorAndBits() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.A.value = 0x0F

		let cycles = try Opcode.CPL.execute(using: vm)

		#expect(cycles == 4)
		#expect(vm.processor.registers.A.value == 0xF0)
		#expect(vm.processor.registers.F[.halfCarry])
		#expect(vm.processor.registers.F[.addSubtract])
		#expect(vm.processor.registers.F[.bit5])
		#expect(!vm.processor.registers.F[.bit3])
	}

	@Test("DAA handles addition correction and carry-out")
	func daaAdditionCorrection() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.A.value = 0x9A
		vm.processor.registers.F[.addSubtract] = false
		vm.processor.registers.F[.halfCarry] = false
		vm.processor.registers.F[.carry] = false

		let cycles = try Opcode.DAA.execute(using: vm)

		#expect(cycles == 4)
		#expect(vm.processor.registers.A.value == 0x00)
		#expect(vm.processor.registers.F[.carry])
		#expect(vm.processor.registers.F[.zero])
		#expect(!vm.processor.registers.F[.addSubtract])
	}

	@Test("DAA handles subtraction correction with half-carry input")
	func daaSubtractionCorrection() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.A.value = 0x0F
		vm.processor.registers.F[.addSubtract] = true
		vm.processor.registers.F[.halfCarry] = true
		vm.processor.registers.F[.carry] = false

		let cycles = try Opcode.DAA.execute(using: vm)

		#expect(cycles == 4)
		#expect(vm.processor.registers.A.value == 0x09)
		#expect(!vm.processor.registers.F[.carry])
		#expect(vm.processor.registers.F[.addSubtract])
	}

	@Test("DAA matches hardware vectors (subset)")
	func daaMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/27.json.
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
			let vm = TestVirtualMachine(program: [0x00])
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)

			_ = try Opcode.DAA.execute(using: vm)

			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
		}
	}

	@Test("NEG matches hardware vectors (subset)")
	func negMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 44.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, finalA: UInt8, finalF: UInt8)] = [
			(0xA811, 0xA813, 0x52, 0xFF, 0xAE, 0xBB),
			(0x71BB, 0x71BD, 0xBB, 0x26, 0x45, 0x13),
			(0x917E, 0x9180, 0x3C, 0x75, 0xC4, 0x93),
			(0xF779, 0xF77B, 0x5B, 0x41, 0xA5, 0xB3)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x44) // NEG
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 8, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("RRD matches hardware vectors (subset)")
	func rrdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 67.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, hl: UInt16, initialMemory: UInt8, finalA: UInt8, finalF: UInt8, finalMemory: UInt8)] = [
			(0xF938, 0xF93A, 0x42, 0x44, 0x098F, 0x38, 0x48, 0x0C, 0x23),
			(0xF998, 0xF99A, 0x9D, 0xD3, 0x7992, 0x91, 0x91, 0x81, 0xD9),
			(0xEAA6, 0xEAA8, 0x83, 0x41, 0x8EC3, 0x26, 0x86, 0x81, 0x32),
			(0x4F15, 0x4F17, 0x4F, 0xFE, 0x2CB4, 0x9D, 0x4D, 0x0C, 0xF9)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x67) // RRD
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.memory.write(vector.hl, vector.initialMemory)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 18, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(vector.hl) == vector.finalMemory, "vector \(index) memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("RLD matches hardware vectors (subset)")
	func rldMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6f.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialA: UInt8, initialF: UInt8, hl: UInt16, initialMemory: UInt8, finalA: UInt8, finalF: UInt8, finalMemory: UInt8)] = [
			(0xA11D, 0xA11F, 0x9F, 0x86, 0xA681, 0x83, 0x98, 0x88, 0x3F),
			(0xC090, 0xC092, 0x7B, 0x73, 0x0D6B, 0x22, 0x72, 0x25, 0x2B),
			(0x743C, 0x743E, 0xAE, 0xA5, 0xBC35, 0xB2, 0xAB, 0xA9, 0x2E),
			(0xDD6B, 0xDD6D, 0x9A, 0x5F, 0x55D4, 0x85, 0x98, 0x89, 0x5A)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x6F) // RLD
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.initialA
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.memory.write(vector.hl, vector.initialMemory)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 18, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.A.value == vector.finalA, "vector \(index) A mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(vector.hl) == vector.finalMemory, "vector \(index) memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPI matches hardware vectors (subset)")
	func cpiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a1.json.
		let vectors: [(a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0x14, 0x84, 0x723D, 0x5877, 0x6B, 0x9E, 0x723E, 0x5876),
			(0xB1, 0xA5, 0x9AA2, 0x2607, 0x2E, 0xB7, 0x9AA3, 0x2606),
			(0x41, 0x58, 0x7748, 0x3F0F, 0x2C, 0x16, 0x7749, 0x3F0E),
			(0x34, 0x40, 0xEF49, 0xB2FC, 0x7C, 0xB6, 0xEF4A, 0xB2FB)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(0x0000, 0xED)
			vm.memory.write(0x0001, 0xA1) // CPI
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.mem)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == 0x0002, "vector \(index) PC mismatch")
		}
	}

	@Test("CPIR matches hardware vectors for repeat and terminate paths (subset)")
	func cpirMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b1.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, repeats: Bool)] = [
			(0xE842, 0xE842, 0xA3, 0xCB, 0xBFF6, 0x1495, 0x91, 0x2F, 0xBFF7, 0x1494, true),
			(0x6B51, 0x6B51, 0x5C, 0xDC, 0xF140, 0x0E99, 0x8E, 0xBE, 0xF141, 0x0E98, true),
			(0xAE12, 0xAE14, 0xCC, 0xD0, 0x0E60, 0x334F, 0xCC, 0x46, 0x0E61, 0x334E, false),
			(0xA448, 0xA44A, 0x69, 0xBD, 0xFDD4, 0x1E51, 0x69, 0x47, 0xFDD5, 0x1E50, false)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB1) // CPIR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.mem)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == (vector.repeats ? 21 : 16), "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPD matches hardware vectors (subset)")
	func cpdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a9.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0x3717, 0x3719, 0xF5, 0xF0, 0xBA2A, 0x97AC, 0x25, 0x86, 0xBA29, 0x97AB),
			(0x1430, 0x1432, 0x26, 0x0E, 0xD5A2, 0xA00D, 0xCA, 0x3E, 0xD5A1, 0xA00C),
			(0xFAD2, 0xFAD4, 0x33, 0x6D, 0x48E0, 0x78AE, 0xE4, 0x3F, 0x48DF, 0x78AD),
			(0x0B5E, 0x0B60, 0xCE, 0x0D, 0x6ACB, 0x8206, 0x10, 0xAF, 0x6ACA, 0x8205)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xA9) // CPD
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.mem)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("CPDR matches hardware vectors (subset)")
	func cpdrMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b9.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, bc: UInt16, mem: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16)] = [
			(0xB4F3, 0xB4F3, 0x2F, 0x4F, 0x20AB, 0x2BD9, 0x4A, 0xA7, 0x20AA, 0x2BD8),
			(0xB5A0, 0xB5A0, 0x99, 0x35, 0x960C, 0x1D81, 0x90, 0x27, 0x960B, 0x1D80),
			(0x9BF0, 0x9BF0, 0x23, 0xFF, 0x57AD, 0xA116, 0x08, 0x1F, 0x57AC, 0xA115),
			(0xFF9D, 0xFF9D, 0xC0, 0x65, 0x5D68, 0xB75B, 0x42, 0x3F, 0x5D67, 0xB75A)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB9) // CPDR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.mem)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDI matches hardware vectors (subset)")
	func ldiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a0.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0xCE39, 0xCE3B, 0x4A, 0xF3, 0xE765, 0xDA43, 0xEDCF, 0xE8, 0xE5, 0xE766, 0xDA44, 0xEDCE),
			(0x731C, 0x731E, 0x3D, 0x7A, 0x5C73, 0xDEE9, 0x4EF5, 0x36, 0x64, 0x5C74, 0xDEEA, 0x4EF4),
			(0xFBF2, 0xFBF4, 0x74, 0xE9, 0xF841, 0x06CA, 0x20E7, 0x8D, 0xC5, 0xF842, 0x06CB, 0x20E6),
			(0x152D, 0x152F, 0xA9, 0x9A, 0xE9C5, 0x616C, 0xE4BA, 0xB1, 0xAC, 0xE9C6, 0x616D, 0xE4B9)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xA0) // LDI
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.DE.value = vector.de
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.src)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDD matches hardware vectors (subset)")
	func lddMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a8.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x048D, 0x048F, 0x87, 0xD9, 0x2A3D, 0xFF85, 0x4D61, 0xA7, 0xED, 0x2A3C, 0xFF84, 0x4D60),
			(0xD09C, 0xD09E, 0x6A, 0x27, 0x9CF8, 0x1B76, 0x5264, 0xBA, 0x05, 0x9CF7, 0x1B75, 0x5263),
			(0xD153, 0xD155, 0x17, 0x5A, 0x5582, 0xFAE5, 0x614E, 0x08, 0x6C, 0x5581, 0xFAE4, 0x614D),
			(0x3AEC, 0x3AEE, 0x7C, 0xD2, 0xA019, 0xD18C, 0x0DB9, 0xC6, 0xE4, 0xA018, 0xD18B, 0x0DB8)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xA8) // LDD
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.DE.value = vector.de
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.src)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDIR matches hardware vectors (subset)")
	func ldirMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b0.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x2D25, 0x2D25, 0xB2, 0x22, 0xD07B, 0x5B54, 0x98EA, 0x89, 0x2C, 0xD07C, 0x5B55, 0x98E9),
			(0x11D4, 0x11D4, 0xDE, 0xDC, 0x5D41, 0x5780, 0xD0E4, 0x2E, 0xC4, 0x5D42, 0x5781, 0xD0E3),
			(0xCBD9, 0xCBD9, 0x24, 0x5B, 0xFD1D, 0xDF06, 0xA26A, 0x9E, 0x4D, 0xFD1E, 0xDF07, 0xA269),
			(0x1567, 0x1567, 0x8C, 0xA2, 0xBEAD, 0x2106, 0xE9DA, 0xD4, 0x84, 0xBEAE, 0x2107, 0xE9D9)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB0) // LDIR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.DE.value = vector.de
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.src)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LDDR matches hardware vectors (subset)")
	func lddrMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b8.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, a: UInt8, f: UInt8, hl: UInt16, de: UInt16, bc: UInt16, src: UInt8, finalF: UInt8, finalHL: UInt16, finalDE: UInt16, finalBC: UInt16)] = [
			(0x562B, 0x562B, 0x7A, 0x75, 0x94F7, 0x5022, 0x0C14, 0xAF, 0x45, 0x94F6, 0x5021, 0x0C13),
			(0x0862, 0x0862, 0x05, 0xD5, 0xCAFA, 0xF9D9, 0x5D05, 0x5E, 0xCD, 0xCAF9, 0xF9D8, 0x5D04),
			(0xAE76, 0xAE76, 0x60, 0x44, 0x79FA, 0x0C00, 0x3F4A, 0xEB, 0x6C, 0x79F9, 0x0BFF, 0x3F49),
			(0x1642, 0x1642, 0xDA, 0x00, 0x1B10, 0xA167, 0x7C3B, 0xC2, 0x04, 0x1B0F, 0xA166, 0x7C3A)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB8) // LDDR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.A.value = vector.a
			vm.processor.registers.F = Flags(rawValue: vector.f)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.DE.value = vector.de
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.src)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.de) == vector.src, "vector \(index) destination write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INI matches hardware vectors (subset)")
	func iniMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a2.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xD3A9, 0xD3AB, 0x34, 0x550F, 0x6662, 0x5B, 0x24, 0x5510, 0x6562, 0x6662),
			(0x5CB7, 0x5CB9, 0xDA, 0x72D5, 0x40ED, 0x75, 0x3D, 0x72D6, 0x3FED, 0x40ED),
			(0x2773, 0x2775, 0xC9, 0xEFB6, 0x1C2E, 0xD5, 0x1B, 0xEFB7, 0x1B2E, 0x1C2E),
			(0x3F9B, 0x3F9D, 0xF6, 0xEEA4, 0xAB13, 0x26, 0xA8, 0xEEA5, 0xAA13, 0xAB13)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xA2) // INI
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("IND matches hardware vectors (subset)")
	func indMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed aa.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x90BE, 0x90C0, 0x1B, 0xAAB0, 0xFA88, 0x29, 0xAC, 0xAAAF, 0xF988, 0xFA88),
			(0xAD64, 0xAD66, 0xB3, 0x757D, 0x7A12, 0xDB, 0x2E, 0x757C, 0x7912, 0x7A12),
			(0xCE02, 0xCE04, 0x2A, 0x5695, 0xC659, 0x6F, 0x80, 0x5694, 0xC559, 0xC659),
			(0x0251, 0x0253, 0x1D, 0xF2B0, 0x299C, 0xC6, 0x3B, 0xF2AF, 0x289C, 0x299C)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xAA) // IND
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUTI matches hardware vectors (subset)")
	func outiMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed a3.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xCA85, 0xCA87, 0x6F, 0x0590, 0xD80A, 0xF2, 0x97, 0x0591, 0xD70A, 0xD70A),
			(0x9301, 0x9303, 0x86, 0xD340, 0x388F, 0x9C, 0x22, 0xD341, 0x378F, 0x378F),
			(0xB0A5, 0xB0A7, 0x8B, 0x01AF, 0xB881, 0x9B, 0xB7, 0x01B0, 0xB781, 0xB781),
			(0x815B, 0x815D, 0x38, 0x1345, 0x1848, 0x72, 0x04, 0x1346, 0x1748, 0x1748)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xA3) // OUTI
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.sourceValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OUTD matches hardware vectors (subset)")
	func outdMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed ab.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xBA1C, 0xBA1E, 0x79, 0xDE11, 0xD993, 0xD0, 0x8E, 0xDE10, 0xD893, 0xD893),
			(0xF722, 0xF724, 0xE3, 0xC9FB, 0xDD58, 0xC0, 0x9F, 0xC9FA, 0xDC58, 0xDC58),
			(0xC9BC, 0xC9BE, 0xA2, 0x3E37, 0xE7D9, 0xD6, 0xB7, 0x3E36, 0xE6D9, 0xE6D9),
			(0xB6D3, 0xB6D5, 0x6A, 0x322B, 0xF3AB, 0xCD, 0xA6, 0x322A, 0xF2AB, 0xF2AB)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xAB) // OUTD
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.sourceValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 16, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INIR repeat path matches hardware vectors (subset)")
	func inirRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b2.json (repeat cases).
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x7BD7, 0x7BD7, 0x74, 0x13B2, 0x6D9D, 0x76, 0x29, 0x13B3, 0x6C9D, 0x6D9D),
			(0x361D, 0x361D, 0x1B, 0x42E9, 0x3237, 0x9A, 0x22, 0x42EA, 0x3137, 0x3237),
			(0x845F, 0x845F, 0xBB, 0xB940, 0xB302, 0xBC, 0x86, 0xB941, 0xB202, 0xB302),
			(0x8B51, 0x8B51, 0x4C, 0x4A2E, 0xD516, 0x1A, 0x8C, 0x4A2F, 0xD416, 0xD516)
		]
		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB2) // INIR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("INDR repeat path matches hardware vectors (subset)")
	func indrRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed ba.json (repeat cases).
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, inputValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x4776, 0x4776, 0xB6, 0xC4B7, 0x6206, 0x51, 0x04, 0xC4B6, 0x6106, 0x6206),
			(0x9F58, 0x9F58, 0x06, 0xBBB2, 0xFCD4, 0xB7, 0x8B, 0xBBB1, 0xFBD4, 0xFCD4),
			(0x05EB, 0x05EB, 0x7A, 0x1868, 0xB99F, 0x22, 0x84, 0x1867, 0xB89F, 0xB99F),
			(0xCE1C, 0xCE1C, 0xCE, 0x3CD2, 0x3739, 0x21, 0x08, 0x3CD1, 0x3639, 0x3739)
		]
		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xBA) // INDR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.ports.write(vector.portAddress, vector.inputValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.memory.read(vector.hl) == vector.inputValue, "vector \(index) memory write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OTIR repeat path matches hardware vectors (subset)")
	func otirRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed b3.json (repeat cases).
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0x5E36, 0x5E36, 0x7D, 0xF698, 0x49EA, 0x1D, 0x0C, 0xF699, 0x48EA, 0x48EA),
			(0x10EE, 0x10EE, 0xBE, 0xB4A3, 0xBAFA, 0xC6, 0x87, 0xB4A4, 0xB9FA, 0xB9FA),
			(0xA806, 0xA806, 0x8A, 0xAE69, 0xF901, 0xEA, 0xAB, 0xAE6A, 0xF801, 0xF801),
			(0xB24B, 0xB24B, 0xF2, 0x9115, 0x18A0, 0xAB, 0x26, 0x9116, 0x17A0, 0x17A0)
		]
		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xB3) // OTIR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.sourceValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("OTDR repeat path matches hardware vectors (subset)")
	func otdrRepeatPathMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed bb.json (repeat cases).
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, hl: UInt16, bc: UInt16, sourceValue: UInt8, finalF: UInt8, finalHL: UInt16, finalBC: UInt16, portAddress: UInt16)] = [
			(0xDD5F, 0xDD5F, 0x44, 0x125C, 0xE1A0, 0xD5, 0x9F, 0x125B, 0xE0A0, 0xE0A0),
			(0x52BF, 0x52BF, 0x51, 0xF013, 0xCFB8, 0xA2, 0x86, 0xF012, 0xCEB8, 0xCEB8),
			(0x50EA, 0x50EA, 0x3C, 0x12D1, 0x2683, 0x83, 0x07, 0x12D0, 0x2583, 0x2583),
			(0x7D6C, 0x7D6C, 0xFD, 0xD6AA, 0xFC6A, 0x7D, 0xAD, 0xD6A9, 0xFB6A, 0xFB6A)
		]
		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0xBB) // OTDR
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.hl
			vm.processor.registers.BC.value = vector.bc
			vm.memory.write(vector.hl, vector.sourceValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 21, "vector \(index) cycles mismatch")
			#expect(vm.ports.read(vector.portAddress) == vector.sourceValue, "vector \(index) output write mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,BC matches hardware vectors (subset)")
	func sbcHLBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 42.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialBC: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x5B5F, 0x5B61, 0x47, 0xFB45, 0x6DFF, 0x9A, 0x8D45),
			(0x97F0, 0x97F2, 0xB2, 0x86F3, 0x7ECF, 0x1E, 0x0824),
			(0xB2ED, 0xB2EF, 0xFD, 0x31A4, 0xAE6B, 0x97, 0x8338),
			(0x10CA, 0x10CC, 0x3B, 0xFFE3, 0x25C7, 0x8A, 0xDA1B)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x42) // SBC HL,BC
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.BC.value = vector.initialBC

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,BC matches hardware vectors (subset)")
	func adcHLBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4a.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialBC: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0xA8DD, 0xA8DF, 0x1F, 0x37AD, 0xB0CF, 0xA8, 0xE87D),
			(0x68AA, 0x68AC, 0x66, 0xD359, 0xEC9F, 0xA9, 0xBFF8),
			(0xBDC1, 0xBDC3, 0x56, 0xC3FB, 0x80FB, 0x05, 0x44F6),
			(0xAD2B, 0xAD2D, 0xA0, 0xE43D, 0xB230, 0x81, 0x966D)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x4A) // ADC HL,BC
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.BC.value = vector.initialBC

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,DE matches hardware vectors (subset)")
	func sbcHLDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 52.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialDE: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x61D4, 0x61D6, 0x2C, 0x6AF1, 0x0ADA, 0x22, 0x6017),
			(0x224A, 0x224C, 0xFD, 0xAA13, 0x96AD, 0x02, 0x1365),
			(0x1A62, 0x1A64, 0x73, 0x273C, 0x1FCB, 0x12, 0x0770),
			(0xDBD7, 0xDBD9, 0xE2, 0x1F2D, 0xB8D2, 0x23, 0x665B)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x52) // SBC HL,DE
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.DE.value = vector.initialDE

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,DE matches hardware vectors (subset)")
	func adcHLDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5a.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialDE: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x50D2, 0x50D4, 0xF2, 0x677B, 0x513D, 0xAC, 0xB8B8),
			(0x75C2, 0x75C4, 0xA7, 0x977A, 0x6DDA, 0x11, 0x0555),
			(0xDD3D, 0xDD3F, 0xA9, 0x4ADB, 0xA613, 0xB0, 0xF0EF),
			(0x9D62, 0x9D64, 0x50, 0x5F6F, 0xB753, 0x11, 0x16C2)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x5A) // ADC HL,DE
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.DE.value = vector.initialDE

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,HL matches hardware vectors (subset)")
	func sbcHLHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 62.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0xC1D4, 0xC1D6, 0x72, 0xB85B, 0x42, 0x0000),
			(0x8DE1, 0x8DE3, 0x32, 0xBF5D, 0x42, 0x0000),
			(0xEF1E, 0xEF20, 0x69, 0x79E3, 0xBB, 0xFFFF),
			(0xECFF, 0xED01, 0xAA, 0x153B, 0x42, 0x0000)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x62) // SBC HL,HL
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,HL matches hardware vectors (subset)")
	func adcHLHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6a.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x0690, 0x0692, 0xDB, 0x0792, 0x08, 0x0F25),
			(0x69C1, 0x69C3, 0xAB, 0x4A23, 0x94, 0x9447),
			(0x7150, 0x7152, 0x9D, 0xEA03, 0x91, 0xD407),
			(0x6038, 0x603A, 0xB2, 0x83B4, 0x05, 0x0768)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x6A) // ADC HL,HL
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("SBC HL,SP matches hardware vectors (subset)")
	func sbcHLSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 72.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialSP: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x050A, 0x050C, 0x46, 0x54A1, 0x4BE1, 0x1A, 0x08C0),
			(0x8E1B, 0x8E1D, 0xCD, 0x7577, 0xD2D9, 0xA7, 0xA29D),
			(0xEE3B, 0xEE3D, 0xA5, 0x4CBC, 0xECC1, 0x1B, 0x5FFA),
			(0x4B6C, 0x4B6E, 0x9E, 0xDA8E, 0xBAFC, 0x1A, 0x1F92)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x72) // SBC HL,SP
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.SP.value = vector.initialSP

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADC HL,SP matches hardware vectors (subset)")
	func adcHLSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 7a.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, initialHL: UInt16, initialSP: UInt16, finalF: UInt8, finalHL: UInt16)] = [
			(0x4DD2, 0x4DD4, 0x76, 0xA348, 0x2D58, 0x90, 0xD0A0),
			(0x3F08, 0x3F0A, 0x91, 0xC051, 0x5FFE, 0x31, 0x2050),
			(0x363D, 0x363F, 0xAB, 0x40B5, 0xD51E, 0x01, 0x15D4),
			(0xD28F, 0xD291, 0x84, 0x9FA2, 0xAB8B, 0x1D, 0x4B2D)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x7A) // ADC HL,SP
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.processor.registers.SP.value = vector.initialSP

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 15, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),BC matches hardware vectors (subset)")
	func ldNNBCMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 43.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialBC: UInt16, finalF: UInt8, finalBC: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x8594, 0x8598, 0xE0, 0x88EB, 0xC288, 0xE0, 0xC288, 0x88, 0xC2),
			(0x853D, 0x8541, 0x83, 0x7D07, 0x8626, 0x83, 0x8626, 0x26, 0x86),
			(0x193B, 0x193F, 0xDD, 0x1863, 0x2DBB, 0xDD, 0x2DBB, 0xBB, 0x2D),
			(0x33FF, 0x3403, 0x99, 0x4A0D, 0xEBD3, 0x99, 0xEBD3, 0xD3, 0xEB)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x43) // LD (nn),BC
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.initialBC

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.memory.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD BC,(nn) matches hardware vectors (subset)")
	func ldBCNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 4b.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialBC: UInt16, finalF: UInt8, finalBC: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x646C, 0x6470, 0xDB, 0xBCA6, 0x2AF8, 0xDB, 0x462A, 0x2A, 0x46),
			(0x62A1, 0x62A5, 0xCA, 0xCBEF, 0x0AAF, 0xCA, 0x2731, 0x31, 0x27),
			(0xF40C, 0xF410, 0x8B, 0xDB32, 0x2DE3, 0x8B, 0xEFD5, 0xD5, 0xEF),
			(0x49AC, 0x49B0, 0x68, 0x58C6, 0xA0BE, 0x68, 0x13F7, 0xF7, 0x13)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x4B) // LD BC,(nn)
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.BC.value = vector.initialBC
			vm.memory.write(vector.address, vector.sourceLow)
			vm.memory.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.BC.value == vector.finalBC, "vector \(index) BC mismatch")
			#expect(vm.memory.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),DE matches hardware vectors (subset)")
	func ldNNDEMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 53.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialDE: UInt16, finalF: UInt8, finalDE: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x7E39, 0x7E3D, 0x84, 0xCBEF, 0x0DEC, 0x84, 0x0DEC, 0xEC, 0x0D),
			(0x1AD0, 0x1AD4, 0xEA, 0x90E6, 0xC992, 0xEA, 0xC992, 0x92, 0xC9),
			(0x485A, 0x485E, 0x60, 0xC057, 0xAA4C, 0x60, 0xAA4C, 0x4C, 0xAA),
			(0x14D4, 0x14D8, 0x72, 0xDED9, 0x88BC, 0x72, 0x88BC, 0xBC, 0x88)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x53) // LD (nn),DE
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.DE.value = vector.initialDE

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.memory.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD DE,(nn) matches hardware vectors (subset)")
	func ldDENNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 5b.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialDE: UInt16, finalF: UInt8, finalDE: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0xCEE1, 0xCEE5, 0xC5, 0x48CB, 0x9222, 0xC5, 0x2691, 0x91, 0x26),
			(0x07C6, 0x07CA, 0x78, 0x312D, 0x3617, 0x78, 0x3BD8, 0xD8, 0x3B),
			(0x97C9, 0x97CD, 0xDC, 0xEEB4, 0xBAFF, 0xDC, 0x5C67, 0x67, 0x5C),
			(0x8999, 0x899D, 0xA8, 0xE926, 0x875E, 0xA8, 0xA79F, 0x9F, 0xA7)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x5B) // LD DE,(nn)
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.DE.value = vector.initialDE
			vm.memory.write(vector.address, vector.sourceLow)
			vm.memory.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.DE.value == vector.finalDE, "vector \(index) DE mismatch")
			#expect(vm.memory.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),HL matches hardware vectors (subset)")
	func ldNNHLMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 63.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialHL: UInt16, finalF: UInt8, finalHL: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0x2304, 0x2308, 0x24, 0x116B, 0x679A, 0x24, 0x679A, 0x9A, 0x67),
			(0x2EAF, 0x2EB3, 0x5E, 0x74BB, 0x79EC, 0x5E, 0x79EC, 0xEC, 0x79),
			(0x5597, 0x559B, 0x0E, 0x22ED, 0x2415, 0x0E, 0x2415, 0x15, 0x24),
			(0x5E0C, 0x5E10, 0x60, 0xB6A0, 0x1306, 0x60, 0x1306, 0x06, 0x13)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x63) // LD (nn),HL
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.memory.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD HL,(nn) matches hardware vectors (subset)")
	func ldHLNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 6b.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialHL: UInt16, finalF: UInt8, finalHL: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x77AB, 0x77AF, 0xAA, 0x8EF8, 0xA704, 0xAA, 0xD821, 0x21, 0xD8),
			(0xE51A, 0xE51E, 0xDC, 0xB5A0, 0x4089, 0xDC, 0xA8C0, 0xC0, 0xA8),
			(0x3C08, 0x3C0C, 0xC9, 0x335B, 0xC196, 0xC9, 0xB792, 0x92, 0xB7),
			(0x58E6, 0x58EA, 0xA1, 0xD45C, 0x1072, 0xA1, 0xCDEB, 0xEB, 0xCD)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x6B) // LD HL,(nn)
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.HL.value = vector.initialHL
			vm.memory.write(vector.address, vector.sourceLow)
			vm.memory.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.HL.value == vector.finalHL, "vector \(index) HL mismatch")
			#expect(vm.memory.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD (nn),SP matches hardware vectors (subset)")
	func ldNNSPMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 73.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialSP: UInt16, finalF: UInt8, finalSP: UInt16, finalLow: UInt8, finalHigh: UInt8)] = [
			(0xB310, 0xB314, 0xB9, 0xA7DB, 0x7DB0, 0xB9, 0x7DB0, 0xB0, 0x7D),
			(0xB356, 0xB35A, 0xF3, 0x86C9, 0x2427, 0xF3, 0x2427, 0x27, 0x24),
			(0xA7E5, 0xA7E9, 0x96, 0x898C, 0x609F, 0x96, 0x609F, 0x9F, 0x60),
			(0x7EC5, 0x7EC9, 0xFA, 0xC1F0, 0x935C, 0xFA, 0x935C, 0x5C, 0x93)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x73) // LD (nn),SP
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.SP.value = vector.initialSP

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.SP.value == vector.finalSP, "vector \(index) SP mismatch")
			#expect(vm.memory.read(vector.address) == vector.finalLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.finalHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("LD SP,(nn) matches hardware vectors (subset)")
	func ldSPNNMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/ed 7b.json.
		let vectors: [(initialPC: UInt16, finalPC: UInt16, initialF: UInt8, address: UInt16, initialSP: UInt16, finalF: UInt8, finalSP: UInt16, sourceLow: UInt8, sourceHigh: UInt8)] = [
			(0x00F9, 0x00FD, 0x55, 0x7394, 0x15A0, 0x55, 0x6BEE, 0xEE, 0x6B),
			(0x8DFB, 0x8DFF, 0xA7, 0x5E89, 0xF4D9, 0xA7, 0xA0A8, 0xA8, 0xA0),
			(0x3A0A, 0x3A0E, 0x6A, 0x2709, 0x5AEE, 0x6A, 0x9CCB, 0xCB, 0x9C),
			(0x84FE, 0x8502, 0x48, 0xF204, 0x001D, 0x48, 0x7254, 0x54, 0x72)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0x00, 0x00, 0x00, 0x00])
			vm.memory.write(vector.initialPC, 0xED)
			vm.memory.write(vector.initialPC &+ 1, 0x7B) // LD SP,(nn)
			vm.memory.write(vector.initialPC &+ 2, UInt8(truncatingIfNeeded: vector.address))
			vm.memory.write(vector.initialPC &+ 3, UInt8(truncatingIfNeeded: vector.address >> 8))
			vm.processor.registers.PC.value = vector.initialPC
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			vm.processor.registers.SP.value = vector.initialSP
			vm.memory.write(vector.address, vector.sourceLow)
			vm.memory.write(vector.address &+ 1, vector.sourceHigh)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.processor.registers.SP.value == vector.finalSP, "vector \(index) SP mismatch")
			#expect(vm.memory.read(vector.address) == vector.sourceLow, "vector \(index) low-byte memory mismatch")
			#expect(vm.memory.read(vector.address &+ 1) == vector.sourceHigh, "vector \(index) high-byte memory mismatch")
			#expect(vm.processor.registers.PC.value == vector.finalPC, "vector \(index) PC mismatch")
		}
	}

	@Test("ADD HL,BC updates undocumented bits and preserves SZPV")
	func addHLBCUpdatesBitFlagsAndPreservesSZPV() throws {
		let vm = TestVirtualMachine(program: [0x09]) // ADD HL,BC
		vm.processor.registers.HL.value = 0x2000
		vm.processor.registers.BC.value = 0x0800
		vm.processor.registers.F[.sign] = true
		vm.processor.registers.F[.zero] = true
		vm.processor.registers.F[.parityOverflow] = true

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 11)
		#expect(vm.processor.registers.HL.value == 0x2800)
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
		#expect(vm.processor.registers.F[.sign])
		#expect(vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.parityOverflow])
	}

	@Test("ADD IX,BC updates undocumented bits and preserves SZPV")
	func addIXBCUpdatesBitFlagsAndPreservesSZPV() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.IX.value = 0x2000
		vm.processor.registers.BC.value = 0x0800
		vm.processor.registers.F[.sign] = true
		vm.processor.registers.F[.zero] = true
		vm.processor.registers.F[.parityOverflow] = true

		let cycles = try IXOpcode.ADD_IX_BC.execute(using: vm)

		#expect(cycles == 15)
		#expect(vm.processor.registers.IX.value == 0x2800)
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
		#expect(vm.processor.registers.F[.sign])
		#expect(vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.parityOverflow])
	}

	@Test("ADD IY,BC updates undocumented bits and preserves SZPV")
	func addIYBCUpdatesBitFlagsAndPreservesSZPV() throws {
		let vm = TestVirtualMachine(program: [0x00])
		vm.processor.registers.IY.value = 0x2000
		vm.processor.registers.BC.value = 0x0800
		vm.processor.registers.F[.sign] = true
		vm.processor.registers.F[.zero] = true
		vm.processor.registers.F[.parityOverflow] = true

		let cycles = try IYOpcode.ADD_IY_BC.execute(using: vm)

		#expect(cycles == 15)
		#expect(vm.processor.registers.IY.value == 0x2800)
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
		#expect(vm.processor.registers.F[.sign])
		#expect(vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.parityOverflow])
	}

	@Test("Maskable interrupt request is serviced between instructions")
	func maskableInterruptRequestIsServicedBetweenInstructions() throws {
		let vm = TestVirtualMachine(program: [
			0xFB, // EI
			0x00, // NOP
			0x76  // HALT (should not execute before interrupt service)
		])
		vm.processor.registers.SP.value = 0xFFFE

		_ = try vm.processor.step(using: vm) // EI
		vm.processor.requestMaskableInterrupt()
		_ = try vm.processor.step(using: vm) // NOP (EI delay slot)
		let cycles = try vm.processor.step(using: vm) // interrupt service

		#expect(cycles == 13)
		#expect(vm.processor.registers.PC.value == 0x0038)
		#expect(vm.processor.registers.SP.value == 0xFFFC)
		let returnAddress: UInt16 = vm.memory.read(valueOfType: UInt16.self, from: 0xFFFC)
		#expect(returnAddress == 0x0002)
		#expect(!vm.processor.maskableInterruptsEnabled)
	}

	@Test("Maskable interrupt in IM2 uses I:FF vector table")
	func maskableInterruptRequestUsesIM2VectorTable() throws {
		let vm = TestVirtualMachine(program: [0x00]) // NOP at PC=0
		vm.processor.registers.PC.value = 0x0000
		vm.processor.registers.SP.value = 0xFFFE
		vm.processor.registers.I.value = 0x12
		vm.processor.interruptMode = .mode2
		vm.processor.maskableInterruptsEnabled = true
		vm.memory.write(0x12FF, 0x78)
		vm.memory.write(0x1300, 0x56)
		vm.processor.requestMaskableInterrupt()

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 19)
		#expect(vm.processor.registers.PC.value == 0x5678)
		#expect(vm.processor.registers.SP.value == 0xFFFC)
		let returnAddress: UInt16 = vm.memory.read(valueOfType: UInt16.self, from: 0xFFFC)
		#expect(returnAddress == 0x0000)
		#expect(!vm.processor.maskableInterruptsEnabled)
		#expect(!vm.processor.maskableInterruptsShadowEnabled)
	}

	@Test("RETN restores IFF1 from IFF2 and pops return address")
	func retnRestoresIFF1AndPopsReturnAddress() throws {
		let vm = TestVirtualMachine(program: [0xED, 0x45]) // RETN
		vm.processor.registers.SP.value = 0x9000
		vm.memory.write(0x9000, 0x34)
		vm.memory.write(0x9001, 0x12)
		vm.processor.maskableInterruptsEnabled = false
		vm.processor.maskableInterruptsShadowEnabled = true

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 14)
		#expect(vm.processor.registers.PC.value == 0x1234)
		#expect(vm.processor.registers.SP.value == 0x9002)
		#expect(vm.processor.maskableInterruptsEnabled)
		#expect(vm.processor.maskableInterruptsShadowEnabled)
	}

	@Test("RETI mirrors RETN CPU state changes")
	func retiRestoresIFF1AndPopsReturnAddress() throws {
		let vm = TestVirtualMachine(program: [0xED, 0x4D]) // RETI
		vm.processor.registers.SP.value = 0xA000
		vm.memory.write(0xA000, 0xAD)
		vm.memory.write(0xA001, 0xDE)
		vm.processor.maskableInterruptsEnabled = true
		vm.processor.maskableInterruptsShadowEnabled = false

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 14)
		#expect(vm.processor.registers.PC.value == 0xDEAD)
		#expect(vm.processor.registers.SP.value == 0xA002)
		#expect(!vm.processor.maskableInterruptsEnabled)
		#expect(!vm.processor.maskableInterruptsShadowEnabled)
	}

	@Test("RETN alias encodings share RETN behavior")
	func retnAliasEncodingsShareBehavior() throws {
		let aliases: [UInt8] = [0x45, 0x55, 0x5D, 0x65, 0x6D, 0x75, 0x7D]

		for (index, opcode) in aliases.enumerated() {
			let vm = TestVirtualMachine(program: [0xED, opcode])
			vm.processor.registers.SP.value = 0x8800
			vm.memory.write(0x8800, 0x00)
			vm.memory.write(0x8801, 0x20)
			vm.processor.maskableInterruptsEnabled = false
			vm.processor.maskableInterruptsShadowEnabled = true

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 14, "alias \(index) cycles mismatch")
			#expect(vm.processor.registers.PC.value == 0x2000, "alias \(index) PC mismatch")
			#expect(vm.processor.registers.SP.value == 0x8802, "alias \(index) SP mismatch")
			#expect(vm.processor.maskableInterruptsEnabled, "alias \(index) IFF1 mismatch")
			#expect(vm.processor.maskableInterruptsShadowEnabled, "alias \(index) IFF2 mismatch")
		}
	}

	@Test("RETN and RETI clear HALT when executed directly")
	func retnAndRetiClearHaltFlagOnExecution() throws {
		let retnVM = TestVirtualMachine(program: [0x00])
		retnVM.processor.registers.SP.value = 0x8800
		retnVM.memory.write(0x8800, 0x34)
		retnVM.memory.write(0x8801, 0x12)
		retnVM.processor.isHalted = true

		let retnCycles = try ExtendedOpcode.RETN.execute(using: retnVM)

		#expect(retnCycles == 14)
		#expect(retnVM.processor.registers.PC.value == 0x1234)
		#expect(!retnVM.processor.isHalted)

		let retiVM = TestVirtualMachine(program: [0x00])
		retiVM.processor.registers.SP.value = 0x9800
		retiVM.memory.write(0x9800, 0xCD)
		retiVM.memory.write(0x9801, 0xAB)
		retiVM.processor.isHalted = true

		let retiCycles = try ExtendedOpcode.RETI.execute(using: retiVM)

		#expect(retiCycles == 14)
		#expect(retiVM.processor.registers.PC.value == 0xABCD)
		#expect(!retiVM.processor.isHalted)
	}

	@Test("CB SET on (HL) writes memory and returns correct cycle count")
	func cbSetOnHLWritesMemory() throws {
		let vm = TestVirtualMachine(program: [0xCB, 0xC6]) // SET 0,(HL)
		vm.processor.registers.HL.value = 0x2000
		vm.memory.write(0x2000, 0x00)

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 15)
		#expect(vm.memory.read(0x2000) == 0x01)
		#expect(vm.processor.registers.PC.value == 0x0002)
	}

	@Test("INC B sets overflow flag only on 7F->80 transition")
	func incBSetsOverflowOnSignedWrap() throws {
		let vm = TestVirtualMachine(program: [
			0x06, 0x7F, // LD B,7Fh
			0x04        // INC B
		])
		vm.processor.registers.F[.carry] = true

		_ = try vm.processor.step(using: vm)
		_ = try vm.processor.step(using: vm)

		#expect(vm.processor.registers.B.value == 0x80)
		#expect(vm.processor.registers.F[.parityOverflow])
		#expect(vm.processor.registers.F[.sign])
		#expect(!vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.carry])
	}

	@Test("DEC B sets overflow flag only on 80->7F transition")
	func decBSetsOverflowOnSignedWrap() throws {
		let vm = TestVirtualMachine(program: [
			0x06, 0x80, // LD B,80h
			0x05        // DEC B
		])
		vm.processor.registers.F[.carry] = true

		_ = try vm.processor.step(using: vm)
		_ = try vm.processor.step(using: vm)

		#expect(vm.processor.registers.B.value == 0x7F)
		#expect(vm.processor.registers.F[.parityOverflow])
		#expect(!vm.processor.registers.F[.sign])
		#expect(!vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.carry])
	}

	@Test("INC B updates undocumented flag bits from result")
	func incBUpdatesBit3AndBit5FromResult() throws {
		let vm = TestVirtualMachine(program: [
			0x06, 0x1F, // LD B,1Fh
			0x04        // INC B -> 20h
		])

		_ = try vm.processor.step(using: vm)
		_ = try vm.processor.step(using: vm)

		#expect(vm.processor.registers.B.value == 0x20)
		#expect(vm.processor.registers.F[.bit5])
		#expect(!vm.processor.registers.F[.bit3])
	}

	@Test("DEC B updates undocumented flag bits from result")
	func decBUpdatesBit3AndBit5FromResult() throws {
		let vm = TestVirtualMachine(program: [
			0x06, 0x09, // LD B,09h
			0x05        // DEC B -> 08h
		])

		_ = try vm.processor.step(using: vm)
		_ = try vm.processor.step(using: vm)

		#expect(vm.processor.registers.B.value == 0x08)
		#expect(!vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
	}

	@Test("DEC (HL) writes decremented value back to memory")
	func decHLWritesBackToMemory() throws {
		let vm = TestVirtualMachine(program: [0x35]) // DEC (HL)
		vm.processor.registers.HL.value = 0x2100
		vm.memory.write(0x2100, 0x01)

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 11)
		#expect(vm.memory.read(0x2100) == 0x00)
		#expect(vm.processor.registers.F[.zero])
	}

	@Test("INC (HL) sets overflow flag on 7F->80 transition")
	func incHLSetsOverflowOnSignedWrap() throws {
		let vm = TestVirtualMachine(program: [0x34]) // INC (HL)
		vm.processor.registers.HL.value = 0x2200
		vm.memory.write(0x2200, 0x7F)

		_ = try vm.processor.step(using: vm)

		#expect(vm.memory.read(0x2200) == 0x80)
		#expect(vm.processor.registers.F[.parityOverflow])
		#expect(vm.processor.registers.F[.sign])
		#expect(!vm.processor.registers.F[.zero])
	}

	@Test("INC (HL) and DEC (HL) update undocumented flag bits from result")
	func incDecHLUpdateBit3AndBit5FromResult() throws {
		let vm = TestVirtualMachine(program: [
			0x34, // INC (HL)
			0x35  // DEC (HL)
		])
		vm.processor.registers.HL.value = 0x2300
		vm.memory.write(0x2300, 0x1F)

		_ = try vm.processor.step(using: vm) // 1F -> 20
		#expect(vm.memory.read(0x2300) == 0x20)
		#expect(vm.processor.registers.F[.bit5])
		#expect(!vm.processor.registers.F[.bit3])

		_ = try vm.processor.step(using: vm) // 20 -> 1F
		#expect(vm.memory.read(0x2300) == 0x1F)
		#expect(!vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
	}

	@Test("DDCB rotate updates indexed memory and destination register")
	func ddcbRotateUpdatesMemoryAndRegister() throws {
		let vm = TestVirtualMachine(program: [0xDD, 0xCB, 0x01, 0x00]) // RLC (IX+1),B
		vm.processor.registers.IX.value = 0x2000
		vm.memory.write(0x2001, 0x81)

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 23)
		#expect(vm.memory.read(0x2001) == 0x03)
		#expect(vm.processor.registers.B.value == 0x03)
		#expect(vm.processor.registers.F[.carry])
		#expect(vm.processor.registers.PC.value == 0x0004)
	}

	@Test("FDCB BIT checks indexed memory and keeps carry flag")
	func fdcbBitChecksMemoryAndKeepsCarry() throws {
		let vm = TestVirtualMachine(program: [0xFD, 0xCB, 0x00, 0x40]) // BIT 0,(IY+0)
		vm.processor.registers.IY.value = 0x3000
		vm.memory.write(0x3000, 0x00)
		vm.processor.registers.F[.carry] = true

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 20)
		#expect(vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.parityOverflow])
		#expect(vm.processor.registers.F[.halfCarry])
		#expect(vm.processor.registers.F[.bit5])
		#expect(!vm.processor.registers.F[.bit3])
		#expect(vm.processor.registers.F[.carry])
		#expect(vm.processor.registers.PC.value == 0x0004)
	}

	@Test("BIT (HL) sources undocumented flag bits from address high byte")
	func bitHLUndocumentedBitsUseAddressHighByte() throws {
		let vm = TestVirtualMachine(program: [0xCB, 0x46]) // BIT 0,(HL)
		vm.processor.registers.HL.value = 0x2800
		vm.memory.write(0x2800, 0x00)

		_ = try vm.processor.step(using: vm)

		#expect(vm.processor.registers.F[.zero])
		#expect(vm.processor.registers.F[.halfCarry])
		#expect(vm.processor.registers.F[.bit5])
		#expect(vm.processor.registers.F[.bit3])
	}

	@Test("DDCB BIT matches hardware vectors (subset)")
	func ddcbBitMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 46.json.
		let vectors: [(ix: UInt16, displacement: UInt8, memoryValue: UInt8, initialF: UInt8, finalF: UInt8)] = [
			(0xDB03, 0xA0, 0x5F, 0xB2, 0x18),
			(0x27D9, 0x69, 0x46, 0x1A, 0x7C),
			(0xC083, 0x86, 0xCE, 0x7D, 0x55),
			(0xC24A, 0x83, 0x08, 0xDD, 0x55)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xDD, 0xCB, vector.displacement, 0x46]) // BIT 0,(IX+d)
			vm.processor.registers.IX.value = vector.ix
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.memoryValue)

			_ = try vm.processor.step(using: vm)

			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
		}
	}

	@Test("FDCB BIT matches hardware vectors (subset)")
	func fdcbBitMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 46.json.
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, memoryValue: UInt8)] = [
			(0x96E0, 0x0C, 0xD8, 0x54, 0x40),
			(0xA630, 0xD6, 0x97, 0x31, 0x41),
			(0x7180, 0xB6, 0x28, 0x74, 0xA0),
			(0x9C8B, 0x32, 0x55, 0x19, 0xBD)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xFD, 0xCB, vector.displacement, 0x46]) // BIT 0,(IY+d)
			vm.processor.registers.IY.value = vector.iy
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.memoryValue)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 20, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.memoryValue, "vector \(index) memory should be unchanged")
		}
	}

	@Test("DDCB RLC indexed memory matches hardware vectors (subset)")
	func ddcbRlcIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 06.json.
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x62D3, 0xFD, 0x36, 0xA0, 0x51, 0xA2),
			(0x217D, 0x7B, 0x8B, 0x09, 0x85, 0x0B),
			(0x4120, 0x08, 0x16, 0xA9, 0xDF, 0xBF),
			(0x6C84, 0x1A, 0x85, 0x85, 0xCA, 0x95)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xDD, 0xCB, vector.displacement, 0x06]) // RLC (IX+d)
			vm.processor.registers.IX.value = vector.ix
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB RLC indexed memory matches hardware vectors (subset)")
	func fdcbRlcIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 06.json.
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x5680, 0xC8, 0x4E, 0x09, 0x85, 0x0B),
			(0x21B1, 0x47, 0xC0, 0x09, 0x85, 0x0B),
			(0x5890, 0x4E, 0xC7, 0x25, 0x90, 0x21),
			(0x9CEE, 0xF2, 0x30, 0x88, 0x6E, 0xDC)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xFD, 0xCB, vector.displacement, 0x06]) // RLC (IY+d)
			vm.processor.registers.IY.value = vector.iy
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DDCB RES indexed memory matches hardware vectors (subset)")
	func ddcbResIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ 86.json.
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x5905, 0xC1, 0x75, 0x75, 0xF7, 0xF6),
			(0xF8FC, 0x87, 0x93, 0x93, 0x4C, 0x4C),
			(0x5B62, 0x14, 0xAA, 0xAA, 0x96, 0x96),
			(0x5055, 0x51, 0x80, 0x80, 0x37, 0x36)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xDD, 0xCB, vector.displacement, 0x86]) // RES 0,(IX+d)
			vm.processor.registers.IX.value = vector.ix
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB RES indexed memory matches hardware vectors (subset)")
	func fdcbResIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ 86.json.
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0xADDF, 0xA8, 0xB8, 0xB8, 0xFD, 0xFC),
			(0x00E2, 0x7E, 0xF0, 0xF0, 0x25, 0x24),
			(0xB7E3, 0xD2, 0xC5, 0xC5, 0x04, 0x04),
			(0x5CC4, 0xAC, 0x72, 0x72, 0x96, 0x96)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xFD, 0xCB, vector.displacement, 0x86]) // RES 0,(IY+d)
			vm.processor.registers.IY.value = vector.iy
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DDCB SET indexed memory matches hardware vectors (subset)")
	func ddcbSetIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/dd cb __ c6.json.
		let vectors: [(ix: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0x593E, 0x38, 0x79, 0x79, 0x4C, 0x4D),
			(0xE68F, 0x67, 0xD9, 0xD9, 0xA6, 0xA7),
			(0x94D6, 0xF8, 0x08, 0x08, 0xCA, 0xCB),
			(0x0F31, 0xBE, 0xA4, 0xA4, 0xB8, 0xB9)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xDD, 0xCB, vector.displacement, 0xC6]) // SET 0,(IX+d)
			vm.processor.registers.IX.value = vector.ix
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.ix &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("FDCB SET indexed memory matches hardware vectors (subset)")
	func fdcbSetIndexedMemoryMatchesHardwareVectorSubset() throws {
		// Subset sourced from SingleStepTests/z80 v1/fd cb __ c6.json.
		let vectors: [(iy: UInt16, displacement: UInt8, initialF: UInt8, finalF: UInt8, source: UInt8, result: UInt8)] = [
			(0xEF84, 0x5F, 0xD8, 0xD8, 0xE2, 0xE3),
			(0x878D, 0x31, 0x68, 0x68, 0xC2, 0xC3),
			(0xF95B, 0xE3, 0x5E, 0x5E, 0x71, 0x71),
			(0x4DC6, 0x40, 0x60, 0x60, 0x3C, 0x3D)
		]

		for (index, vector) in vectors.enumerated() {
			let vm = TestVirtualMachine(program: [0xFD, 0xCB, vector.displacement, 0xC6]) // SET 0,(IY+d)
			vm.processor.registers.IY.value = vector.iy
			vm.processor.registers.F = Flags(rawValue: vector.initialF)
			let address = vector.iy &+ UInt16(bitPattern: Int16(Int8(bitPattern: vector.displacement)))
			vm.memory.write(address, vector.source)

			let cycles = try vm.processor.step(using: vm)

			#expect(cycles == 23, "vector \(index) cycles mismatch")
			#expect(vm.processor.registers.F.rawValue == vector.finalF, "vector \(index) F mismatch")
			#expect(vm.memory.read(address) == vector.result, "vector \(index) memory mismatch")
		}
	}

	@Test("DD prefix falls back to base opcode for non-IX instruction")
	func ddPrefixFallsBackToBaseOpcode() throws {
		let vm = TestVirtualMachine(program: [0xDD, 0x3E, 0x42]) // DD + LD A,42h

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 11)
		#expect(vm.processor.registers.A.value == 0x42)
		#expect(vm.processor.registers.PC.value == 0x0003)
	}

	@Test("FD prefix falls back to base opcode for non-IY instruction")
	func fdPrefixFallsBackToBaseOpcode() throws {
		let vm = TestVirtualMachine(program: [0xFD, 0x06, 0x99]) // FD + LD B,99h

		let cycles = try vm.processor.step(using: vm)

		#expect(cycles == 11)
		#expect(vm.processor.registers.B.value == 0x99)
		#expect(vm.processor.registers.PC.value == 0x0003)
	}

	@Test("Disassembler returns full output for valid bytes")
	func disassemblerReturnsFullOutputForValidBytes() throws {
		let program = Program(data: Data([0x00, 0x00]))
		let output = try program.disassembled

		#expect(output == "NOP\nNOP")
	}

	@Test("Disassembler throws on truncated instruction")
	func disassemblerThrowsOnTruncatedInstruction() throws {
		let program = Program(data: Data([0x01, 0x34]))
		var receivedUnexpectedEndOfProgram = false

		do {
			_ = try program.disassembled
			Issue.record("Expected disassembler to throw")
		}
		catch let error as ProgramError {
			switch error {
				case .unexpectedEndOfProgram:
					receivedUnexpectedEndOfProgram = true
				default:
					Issue.record("Expected unexpectedEndOfProgram, got \(error)")
			}
		}
		catch {
			Issue.record("Unexpected error: \(error)")
		}

		#expect(receivedUnexpectedEndOfProgram)
	}

	@Test("Disassembler throws invalidOpcode for unknown ED-prefixed opcode")
	func disassemblerThrowsInvalidOpcodeForUnknownEDPrefixedOpcode() throws {
		let program = Program(data: Data([0xED, 0x00]))
		var receivedInvalidOpcode = false

		do {
			_ = try program.disassembled
			Issue.record("Expected disassembler to throw")
		}
		catch let error as ProgramError {
			switch error {
				case .invalidOpcode(let byte, let offset):
					receivedInvalidOpcode = true
					#expect(byte == 0x00)
					#expect(offset == 0)
				default:
					Issue.record("Expected invalidOpcode, got \(error)")
			}
		}
		catch {
			Issue.record("Unexpected error: \(error)")
		}

		#expect(receivedInvalidOpcode)
	}

	@Test("Primary opcode table single-steps without throwing")
	func primaryOpcodeTableSingleStepsWithoutThrowing() throws {
		for byte in UInt8.min...UInt8.max {
			try stepShouldNotThrow(
				program: [byte, 0x00, 0x00, 0x00],
				context: String(format: "primary opcode 0x%02X", byte)
			)
		}
	}

	@Test("ED opcode table single-steps without throwing")
	func edOpcodeTableSingleStepsWithoutThrowing() throws {
		for byte in UInt8.min...UInt8.max {
			try stepShouldNotThrow(
				program: [0xED, byte, 0x00, 0x00],
				context: String(format: "ED opcode 0x%02X", byte)
			)
		}
	}

	@Test("CB opcode table single-steps without throwing")
	func cbOpcodeTableSingleStepsWithoutThrowing() throws {
		for byte in UInt8.min...UInt8.max {
			try stepShouldNotThrow(
				program: [0xCB, byte, 0x00, 0x00],
				configure: { vm in
					vm.processor.registers.HL.value = 0x4000
				},
				context: String(format: "CB opcode 0x%02X", byte)
			)
		}
	}

	@Test("DD/FD opcode tables single-step without throwing")
	func ddAndFdOpcodeTablesSingleStepWithoutThrowing() throws {
		for byte in UInt8.min...UInt8.max {
			try stepShouldNotThrow(
				program: [0xDD, byte, 0x00, 0x00],
				configure: { vm in
					vm.processor.registers.IX.value = 0x4000
				},
				context: String(format: "DD opcode 0x%02X", byte)
			)

			try stepShouldNotThrow(
				program: [0xFD, byte, 0x00, 0x00],
				configure: { vm in
					vm.processor.registers.IY.value = 0x4000
				},
				context: String(format: "FD opcode 0x%02X", byte)
			)
		}
	}

	@Test("DDCB/FDCB opcode tables single-step without throwing")
	func ddcbAndFdcbOpcodeTablesSingleStepWithoutThrowing() throws {
		for byte in UInt8.min...UInt8.max {
			try stepShouldNotThrow(
				program: [0xDD, 0xCB, 0x01, byte],
				configure: { vm in
					vm.processor.registers.IX.value = 0x4000
				},
				context: String(format: "DDCB opcode 0x%02X", byte)
			)

			try stepShouldNotThrow(
				program: [0xFD, 0xCB, 0x01, byte],
				configure: { vm in
					vm.processor.registers.IY.value = 0x4000
				},
				context: String(format: "FDCB opcode 0x%02X", byte)
			)
		}
	}

	private func stepShouldNotThrow(
		program: [UInt8],
		configure: ((TestVirtualMachine) -> Void)? = nil,
		context: String
	) throws {
		let vm = TestVirtualMachine(program: program)
		vm.processor.registers.SP.value = 0xFFFE
		configure?(vm)

		do {
			_ = try vm.processor.step(using: vm)
		}
		catch {
			#expect(Bool(false), "\(context) threw \(error)")
		}
	}
}
