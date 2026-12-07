//
//  DifferentialTests.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
@testable import Z80
import Z80Core

/// Runs every instruction from random states on both the old `Z80` class
/// and the new ``Z80CPU``, and checks they agree on registers, T-states and
/// memory.
///
/// The old core passes zexall and almost all Fuse cases, so it is a second
/// opinion on the cases Fuse doesn't cover: other operand values, flag
/// combinations and addresses. Where the old core is known to be wrong
/// (the Fuse cases listed in `known-failures.txt`), that part isn't
/// compared; see ``Exception``.
@Suite("Z80CPU differential against the old core")
struct DifferentialTests {
	/// Random states tried per opcode.
	static let trials = 64

	@Test("Every instruction agrees with the old core from random states")
	func everyInstructionAgrees() throws {
		var random = SplitMix64(seed: 0x5EED_2026_1207)
		let memory = (0..<65_536).map { _ in UInt8.random(in: .min ... .max, using: &random) }

		var failures: [String] = []
		var compared = 0
		for encoding in Self.encodings() {
			for _ in 0..<Self.trials {
				let state = RandomState(using: &random)
				if let mismatch = try compare(encoding, state, memory) {
					failures.append(mismatch)
					break // one report per encoding is enough
				}
				compared += 1
			}
		}

		print("Differential: \(compared) runs over \(Self.encodings().count) encodings, \(failures.count) disagree")
		#expect(failures.isEmpty, "\(failures.count) encoding(s) disagree:\n\(failures.joined(separator: "\n"))")
	}

	/// The leading bytes of every instruction: unprefixed, CB, ED, DD, FD,
	/// DD CB and FD CB (the CB forms with a fixed displacement slot, filled
	/// in randomly). Encodings where the old core is wrong about everything
	/// are left out.
	static func encodings() -> [[UInt8]] {
		var result: [[UInt8]] = []
		for opcode in UInt8.min...UInt8.max {
			switch opcode {
				case 0x76, 0xFB: // HALT (PC convention) and EI (IFF timing) differ
					break
				case 0xCB, 0xDD, 0xED, 0xFD:
					break
				default:
					result.append([opcode])
			}
			result.append([0xCB, opcode])
			if opcode != 0x6E { // ED 6E: the old core picks the wrong IM
				result.append([0xED, opcode])
			}
			for prefix: UInt8 in [0xDD, 0xFD] {
				// Chained prefixes count R differently in the old core.
				if ![0x76, 0xFB, 0xDD, 0xED, 0xFD].contains(opcode) {
					result.append([prefix, opcode])
				}
				result.append([prefix, 0xCB, 0x00, opcode])
			}
		}
		return result
	}

	/// Runs one encoding from one state on both cores; returns a description
	/// of the first disagreement, if any.
	private func compare(_ encoding: [UInt8], _ state: RandomState, _ memory: [UInt8]) throws -> String? {
		var memory = memory
		var instruction = encoding + state.operands
		if instruction.count >= 4 && encoding.count == 4 {
			instruction[2] = state.operands[0] // DD CB d op: random displacement
		}
		for (offset, byte) in instruction.enumerated() {
			memory[Int(state.pc &+ UInt16(offset))] = byte
		}

		// The new core.
		var bus = TestBus(memory: memory)
		var cpu = Z80CPU()
		state.apply(to: &cpu)
		let newCycles = cpu.step(&bus)

		// The old core.
		let machine = ConformanceMachine(memory: memory)
		let old = machine.processor
		state.apply(to: old)
		let oldCycles: Int
		do {
			oldCycles = try old.step(using: machine)
		}
		catch {
			return "\(Self.name(encoding)): old core threw \(error)"
		}

		let exception = Exception(encoding, cpu: cpu)
		var differences: [String] = []
		func check<T: BinaryInteger>(_ label: String, _ new: T, _ old: T) {
			if new != old {
				differences.append("\(label) new \(String(new, radix: 16)) old \(String(old, radix: 16))")
			}
		}
		check("A", cpu.a, old.registers.A.value)
		check("F", cpu.f & ~exception.ignoredFlags, old.registers.F.rawValue & ~exception.ignoredFlags)
		check("BC", cpu.bc, old.registers.BC.value)
		check("DE", cpu.de, old.registers.DE.value)
		check("HL", cpu.hl, old.registers.HL.value)
		check("IX", cpu.ix, old.registers.IX.value)
		check("IY", cpu.iy, old.registers.IY.value)
		check("SP", cpu.sp, old.registers.SP.value)
		check("PC", cpu.pc, old.registers.PC.value)
		check("I", cpu.i, old.registers.I.value)
		check("R", cpu.r, old.registers.R.value)
		check("IM", cpu.interruptMode, old.interruptMode.rawValue)
		check("T", newCycles, oldCycles)
		if cpu.iff1 != old.maskableInterruptsEnabled || cpu.iff2 != old.maskableInterruptsShadowEnabled {
			differences.append("IFF new \(cpu.iff1)/\(cpu.iff2) old \(old.maskableInterruptsEnabled)/\(old.maskableInterruptsShadowEnabled)")
		}
		old.registers.swapAll()
		check("AF'", cpu.afAlternate, old.registers.AF.value)
		check("BC'", cpu.bcAlternate, old.registers.BC.value)
		check("DE'", cpu.deAlternate, old.registers.DE.value)
		check("HL'", cpu.hlAlternate, old.registers.HL.value)

		let oldMemory = (machine.memory as! FlatMemory).bytes
		let memoryMatches = bus.memory.withUnsafeBytes { new in
			oldMemory.withUnsafeBytes { old in memcmp(new.baseAddress!, old.baseAddress!, 65_536) == 0 }
		}
		if !memoryMatches, let address = (0..<65_536).first(where: { bus.memory[$0] != oldMemory[$0] }) {
			differences.append("(\(String(address, radix: 16))) new \(bus.memory[address]) old \(oldMemory[address])")
		}

		guard !differences.isEmpty else {
			return nil
		}
		return "\(Self.name(encoding)) [\(state)]: \(differences.joined(separator: ", "))"
	}

	static func name(_ encoding: [UInt8]) -> String {
		encoding.map { hex($0, digits: 2) }.joined(separator: " ")
	}
}

/// Where the old core is known to disagree with Fuse, and so with the new
/// core. Each matches an entry in `Resources/Fuse/known-failures.txt`.
struct Exception {
	var ignoredFlags: UInt8 = 0

	init(_ encoding: [UInt8], cpu: Z80CPU) {
		let opcode = encoding.last ?? 0
		// BIT n,(HL): bits 3 and 5 come from MEMPTR, which the old core
		// doesn't model.
		if encoding.count == 2 && encoding[0] == 0xCB && opcode & 0xC7 == 0x46 {
			ignoredFlags = Z80CPU.Flag.bits3And5
		}
		// INIR, INDR, OTIR, OTDR and CPDR: the old core's flags are wrong
		// when they repeat.
		if encoding.count == 2 && encoding[0] == 0xED && [0xB2, 0xB3, 0xBA, 0xBB, 0xB9].contains(opcode) {
			ignoredFlags = 0xFF
		}
		// LDIR, LDDR, CPIR while repeating: the old core takes bits 3 and 5
		// from PC's high byte (David Banks's 2018 findings on the real
		// chip); Fuse's tests, and so the new core, take them from the byte
		// moved or compared, as when not repeating.
		if encoding.count == 2 && encoding[0] == 0xED && [0xB0, 0xB1, 0xB8].contains(opcode) {
			ignoredFlags = Z80CPU.Flag.bits3And5
		}
	}
}

/// A random register file, PC and the bytes after the opcode.
struct RandomState: CustomStringConvertible {
	var af, bc, de, hl, afAlt, bcAlt, deAlt, hlAlt, ix, iy, sp, pc: UInt16
	var i, r: UInt8
	var iff1, iff2: Bool
	var im: UInt8
	var operands: [UInt8]

	init(using random: inout SplitMix64) {
		func word() -> UInt16 { UInt16.random(in: .min ... .max, using: &random) }
		af = word(); bc = word(); de = word(); hl = word()
		afAlt = word(); bcAlt = word(); deAlt = word(); hlAlt = word()
		ix = word(); iy = word(); sp = word()
		pc = word()
		i = UInt8.random(in: .min ... .max, using: &random)
		r = UInt8.random(in: .min ... .max, using: &random)
		iff1 = Bool.random(using: &random)
		iff2 = Bool.random(using: &random)
		im = UInt8.random(in: 0...2, using: &random)
		operands = (0..<3).map { _ in UInt8.random(in: .min ... .max, using: &random) }
	}

	func apply(to cpu: inout Z80CPU) {
		cpu.af = af; cpu.bc = bc; cpu.de = de; cpu.hl = hl
		cpu.afAlternate = afAlt; cpu.bcAlternate = bcAlt; cpu.deAlternate = deAlt; cpu.hlAlternate = hlAlt
		cpu.ix = ix; cpu.iy = iy; cpu.sp = sp; cpu.pc = pc
		cpu.i = i; cpu.r = r
		cpu.iff1 = iff1; cpu.iff2 = iff2
		cpu.interruptMode = im
	}

	func apply(to cpu: Z80) {
		cpu.registers.AF.value = afAlt
		cpu.registers.BC.value = bcAlt
		cpu.registers.DE.value = deAlt
		cpu.registers.HL.value = hlAlt
		cpu.registers.swapAll()
		cpu.registers.AF.value = af
		cpu.registers.BC.value = bc
		cpu.registers.DE.value = de
		cpu.registers.HL.value = hl
		cpu.registers.IX.value = ix
		cpu.registers.IY.value = iy
		cpu.registers.SP.value = sp
		cpu.registers.PC.value = pc
		cpu.registers.I.value = i
		cpu.registers.R.value = r
		cpu.maskableInterruptsEnabled = iff1
		cpu.maskableInterruptsShadowEnabled = iff2
		cpu.interruptMode = Z80.InterruptMode(rawValue: im) ?? .mode0
	}

	var description: String {
		"AF=\(hex(af, digits: 4)) BC=\(hex(bc, digits: 4)) HL=\(hex(hl, digits: 4)) PC=\(hex(pc, digits: 4)) SP=\(hex(sp, digits: 4))"
	}
}

/// A small, fast, seedable generator, so failures reproduce.
struct SplitMix64: RandomNumberGenerator {
	private var state: UInt64

	init(seed: UInt64) {
		state = seed
	}

	mutating func next() -> UInt64 {
		state &+= 0x9E37_79B9_7F4A_7C15
		var z = state
		z = (z ^ (z >> 30)) &* 0xBF58_476D_1CE4_E5B9
		z = (z ^ (z >> 27)) &* 0x94D0_49BB_1331_11EB
		return z ^ (z >> 31)
	}
}
