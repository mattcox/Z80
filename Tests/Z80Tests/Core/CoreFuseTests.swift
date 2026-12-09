//
//  CoreFuseTests.swift
//  Z80Tests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
import Z80Core

/// Runs the Fuse emulator's per-instruction tests on ``Z80CPU``, checking
/// everything Fuse records: all registers including MEMPTR, the T-state
/// count, memory, and every bus event with the T-state it happens on. The
/// events pin down the order and timing of each memory, I/O and internal
/// cycle, which is what exact Spectrum contention depends on.
///
@Suite("Z80CPU Fuse conformance")
struct CoreFuseTests {
/// Cases that stop while a block instruction repeats. Fuse predates the
/// 2018 findings on the real chip, which Z80Core follows: a repeat takes
/// bits 3 and 5 from PC, and block I/O also changes H and P/V. The
/// SingleStepTests vectors in ``CoreStepTests`` check those flags.
///
	static let repeatingBlockCases: Set<String> = ["edb2_1", "edb3_1", "edb9_2", "edbb_1"]

	@Test("Every Fuse case matches, including bus events and MEMPTR")
	func allCasesMatch() throws {
		let cases = try FuseCase.loadAll()
		#expect(cases.count > 1_000, "Expected over a thousand Fuse cases, found \(cases.count)")

		var failures: [String] = []
		var repeatingFlagCases: [String] = []
		for testCase in cases {
			let mismatches = testCase.run()
			if mismatches.isEmpty {
				continue
			}
			if Self.repeatingBlockCases.contains(testCase.name),
			   mismatches == ["F differs only in bits 3, 5, H and P/V"] {
				repeatingFlagCases.append(testCase.name)
				continue
			}
			failures.append("\(testCase.name): \(mismatches.joined(separator: ", "))")
		}
		#expect(
			repeatingFlagCases.count == Self.repeatingBlockCases.count,
			"Expected the flags of \(Self.repeatingBlockCases.sorted()) to differ from Fuse, got \(repeatingFlagCases)"
		)

		print("Z80CPU Fuse: \(cases.count - failures.count - repeatingFlagCases.count)/\(cases.count) cases match exactly, \(repeatingFlagCases.count) differ only in a repeating block instruction's flags")
		#expect(failures.isEmpty, "\(failures.count) Fuse case(s) failed:\n\(failures.joined(separator: "\n"))")
	}
}

extension FuseCase {
/// Runs the case on ``Z80CPU`` and lists every difference.
///
/// - Returns: A description of each difference. Empty if the case matches.
///
	func run() -> [String] {
		var bus = TestBus(memory: (0..<65_536).map { Self.fillPattern[$0 % 4] })
		for block in initial.memory {
			bus.load(block.bytes, at: block.address)
		}
		bus.recordsEvents = true

		var cpu = Z80CPU()
		cpu.af = initial.af
		cpu.bc = initial.bc
		cpu.de = initial.de
		cpu.hl = initial.hl
		cpu.afAlternate = initial.afAlt
		cpu.bcAlternate = initial.bcAlt
		cpu.deAlternate = initial.deAlt
		cpu.hlAlternate = initial.hlAlt
		cpu.ix = initial.ix
		cpu.iy = initial.iy
		cpu.sp = initial.sp
		cpu.pc = initial.pc
		cpu.wz = initial.memptr
		cpu.i = initial.i
		cpu.r = initial.r
		cpu.iff1 = initial.iff1
		cpu.iff2 = initial.iff2
		cpu.interruptMode = initial.im
		cpu.isHalted = initial.halted

		cpu.run(until: initial.tStates, &bus)

		var mismatches: [String] = []
		func check<T: BinaryInteger>(_ label: String, _ actual: T, _ wanted: T) {
			if actual != wanted {
				mismatches.append("\(label) \(String(actual, radix: 16))≠\(String(wanted, radix: 16))")
			}
		}
		func check(_ label: String, _ actual: Bool, _ wanted: Bool) {
			if actual != wanted {
				mismatches.append("\(label) \(actual)≠\(wanted)")
			}
		}

		let repeatFlags = Z80CPU.Flag.bits3And5 | Z80CPU.Flag.halfCarry | Z80CPU.Flag.parityOverflow
		let flagDifference = UInt8(truncatingIfNeeded: cpu.af ^ expected.af)
		if cpu.af >> 8 == expected.af >> 8 && flagDifference != 0 && flagDifference & ~repeatFlags == 0 {
			mismatches.append("F differs only in bits 3, 5, H and P/V")
		}
		else {
			check("AF", cpu.af, expected.af)
		}
		check("BC", cpu.bc, expected.bc)
		check("DE", cpu.de, expected.de)
		check("HL", cpu.hl, expected.hl)
		check("AF'", cpu.afAlternate, expected.afAlt)
		check("BC'", cpu.bcAlternate, expected.bcAlt)
		check("DE'", cpu.deAlternate, expected.deAlt)
		check("HL'", cpu.hlAlternate, expected.hlAlt)
		check("IX", cpu.ix, expected.ix)
		check("IY", cpu.iy, expected.iy)
		check("SP", cpu.sp, expected.sp)
		check("PC", cpu.pc, expected.pc)
		check("MEMPTR", cpu.wz, expected.memptr)
		check("I", cpu.i, expected.i)
		check("R", cpu.r, expected.r)
		check("IFF1", cpu.iff1, expected.iff1)
		check("IFF2", cpu.iff2, expected.iff2)
		check("IM", cpu.interruptMode, expected.im)
		check("halted", cpu.isHalted, expected.halted)
		check("T", cpu.cycles, expected.tStates)

		for block in expected.memory {
			for (offset, byte) in block.bytes.enumerated() {
				let address = block.address &+ UInt16(offset)
				check("(\(String(address, radix: 16)))", bus.memory[Int(address)], byte)
			}
		}

		if bus.events != expected.events {
			let firstDifference = zip(bus.events, expected.events).enumerated().first { $0.element.0 != $0.element.1 }?.offset
				?? min(bus.events.count, expected.events.count)
			let actual = firstDifference < bus.events.count ? bus.events[firstDifference] : "end"
			let wanted = firstDifference < expected.events.count ? expected.events[firstDifference] : "end"
			mismatches.append("event \(firstDifference): \(actual) ≠ \(wanted)")
		}
		return mismatches
	}
}
