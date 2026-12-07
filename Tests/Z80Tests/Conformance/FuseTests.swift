//
//  FuseTests.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
@testable import Z80

/// Runs the Fuse emulator's per-instruction Z80 tests.
///
/// Each case sets up registers and memory, runs instructions until a given
/// number of T-states has passed, then checks registers, T-states and the
/// memory the instruction wrote. Fuse also lists the bus events (memory
/// reads, writes and contention points) for each case; the old core has no
/// per-access timing, so only `CoreFuseTests` checks them.
///
/// MEMPTR (the hidden WZ register) isn't modelled by the old core and is not
/// compared here.
///
/// Cases the current core is known to get wrong are listed in
/// `Resources/Fuse/known-failures.txt`. The test fails if any *other* case
/// fails, or if a known failure starts passing (so the list stays accurate).
@Suite("Fuse conformance")
struct FuseTests {
	@Test("All Fuse cases match, apart from known failures")
	func allCasesMatch() throws {
		let cases = try FuseCase.loadAll()
		let knownFailures = try FuseCase.knownFailures()
		#expect(cases.count > 1_000, "Expected over a thousand Fuse cases, found \(cases.count)")

		var unexpectedFailures: [String] = []
		var unexpectedPasses: [String] = []
		var failureCount = 0

		for testCase in cases {
			let mismatches = testCase.run()
			if !mismatches.isEmpty {
				failureCount += 1
			}
			let isKnown = knownFailures.contains(testCase.name)
			if !mismatches.isEmpty && !isKnown {
				unexpectedFailures.append("\(testCase.name): \(mismatches.joined(separator: ", "))")
			}
			else if mismatches.isEmpty && isKnown {
				unexpectedPasses.append(testCase.name)
			}
		}

		print("Fuse: \(cases.count - failureCount)/\(cases.count) cases pass (\(knownFailures.count) known failures)")

		#expect(
			unexpectedFailures.isEmpty,
			"\(unexpectedFailures.count) Fuse case(s) failed:\n\(unexpectedFailures.joined(separator: "\n"))"
		)
		#expect(
			unexpectedPasses.isEmpty,
			"These cases now pass; remove them from known-failures.txt:\n\(unexpectedPasses.joined(separator: "\n"))"
		)
	}

	/// Prints every failing case name, for (re)building `known-failures.txt`:
	///
	///     FUSE_LIST_FAILURES=1 swift test --filter FuseTests
	@Test(
		"List failing cases",
		.enabled(if: ProcessInfo.processInfo.environment["FUSE_LIST_FAILURES"] != nil)
	)
	func listFailingCases() throws {
		for testCase in try FuseCase.loadAll() {
			let mismatches = testCase.run()
			if !mismatches.isEmpty {
				print("FUSE-FAIL \(testCase.name)\t\(mismatches.joined(separator: ", "))")
			}
		}
	}
}

/// One Fuse test case: its starting state and what it should end as.
struct FuseCase {
	struct State {
		var af: UInt16, bc: UInt16, de: UInt16, hl: UInt16
		var afAlt: UInt16, bcAlt: UInt16, deAlt: UInt16, hlAlt: UInt16
		var ix: UInt16, iy: UInt16, sp: UInt16, pc: UInt16, memptr: UInt16
		var i: UInt8, r: UInt8
		var iff1: Bool, iff2: Bool
		var im: UInt8
		var halted: Bool
		var tStates: Int
		var memory: [(address: UInt16, bytes: [UInt8])]
		/// Bus events, for expected states only: `"4 MR 0000 00"`, with
		/// Fuse's spacing collapsed.
		var events: [String] = []
	}

	let name: String
	let initial: State
	let expected: State

	/// Fuse fills memory with this repeating pattern before loading a case.
	static let fillPattern: [UInt8] = [0xDE, 0xAD, 0xBE, 0xEF]

	/// Runs the case on the current core and lists every difference.
	func run() -> [String] {
		var bytes = (0..<65_536).map { Self.fillPattern[$0 % 4] }
		for block in initial.memory {
			for (offset, byte) in block.bytes.enumerated() {
				bytes[Int(block.address) &+ offset & 0xFFFF] = byte
			}
		}

		let machine = ConformanceMachine(memory: bytes)
		let cpu = machine.processor
		cpu.registers.AF.value = initial.afAlt
		cpu.registers.BC.value = initial.bcAlt
		cpu.registers.DE.value = initial.deAlt
		cpu.registers.HL.value = initial.hlAlt
		cpu.registers.swapAll()
		cpu.registers.AF.value = initial.af
		cpu.registers.BC.value = initial.bc
		cpu.registers.DE.value = initial.de
		cpu.registers.HL.value = initial.hl
		cpu.registers.IX.value = initial.ix
		cpu.registers.IY.value = initial.iy
		cpu.registers.SP.value = initial.sp
		cpu.registers.PC.value = initial.pc
		cpu.registers.I.value = initial.i
		cpu.registers.R.value = initial.r
		cpu.maskableInterruptsEnabled = initial.iff1
		cpu.maskableInterruptsShadowEnabled = initial.iff2
		cpu.interruptMode = Z80.InterruptMode(rawValue: initial.im) ?? .mode0
		cpu.isHalted = initial.halted

		var tStates = 0
		do {
			while tStates < initial.tStates {
				tStates += try cpu.step(using: machine)
			}
		}
		catch {
			return ["threw \(error)"]
		}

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

		check("AF", cpu.registers.AF.value, expected.af)
		check("BC", cpu.registers.BC.value, expected.bc)
		check("DE", cpu.registers.DE.value, expected.de)
		check("HL", cpu.registers.HL.value, expected.hl)
		check("IX", cpu.registers.IX.value, expected.ix)
		check("IY", cpu.registers.IY.value, expected.iy)
		check("SP", cpu.registers.SP.value, expected.sp)
		check("PC", cpu.registers.PC.value, expected.pc)
		check("I", cpu.registers.I.value, expected.i)
		check("R", cpu.registers.R.value, expected.r)
		check("IFF1", cpu.maskableInterruptsEnabled, expected.iff1)
		check("IFF2", cpu.maskableInterruptsShadowEnabled, expected.iff2)
		check("IM", cpu.interruptMode.rawValue, expected.im)
		check("halted", cpu.isHalted, expected.halted)
		check("T", tStates, expected.tStates)

		cpu.registers.swapAll()
		check("AF'", cpu.registers.AF.value, expected.afAlt)
		check("BC'", cpu.registers.BC.value, expected.bcAlt)
		check("DE'", cpu.registers.DE.value, expected.deAlt)
		check("HL'", cpu.registers.HL.value, expected.hlAlt)

		for block in expected.memory {
			for (offset, byte) in block.bytes.enumerated() {
				let address = block.address &+ UInt16(offset)
				check("(\(String(address, radix: 16)))", machine.memory.read(address), byte)
			}
		}
		return mismatches
	}
}

// MARK: - Parsing

extension FuseCase {
	static func loadAll() throws -> [FuseCase] {
		let inputs = try parseInputs(text(of: "Fuse/tests.in"))
		let expectations = try parseExpectations(text(of: "Fuse/tests.expected"))
		return try inputs.map { name, initial in
			guard let expected = expectations[name] else {
				throw ConformanceResourceError.malformed("no expected result for \(name)")
			}
			return FuseCase(name: name, initial: initial, expected: expected)
		}
	}

	static func knownFailures() throws -> Set<String> {
		guard let text = try? text(of: "Fuse/known-failures.txt") else {
			return []
		}
		return Set(
			text.split(separator: "\n")
				.map { line in line[..<(line.firstIndex(of: "#") ?? line.endIndex)] }
				.map { $0.trimmingCharacters(in: .whitespaces) }
				.filter { !$0.isEmpty }
		)
	}

	private static func text(of path: String) throws -> String {
		String(decoding: try conformanceResource(path), as: UTF8.self)
	}

	/// `tests.in`: name, register line, state line, memory blocks, `-1`.
	private static func parseInputs(_ text: String) throws -> [(String, State)] {
		var lines = text.split(separator: "\n", omittingEmptySubsequences: true)[...]
		var cases: [(String, State)] = []
		while let name = lines.popFirst() {
			var state = try parseRegisters(lines.popFirst(), lines.popFirst(), name: name)
			state.memory = try parseMemory(&lines, name: name)
			cases.append((String(name), state))
		}
		return cases
	}

	/// `tests.expected`: name, indented bus events, register line, state
	/// line, memory blocks (each ending `-1`), then a blank line.
	private static func parseExpectations(_ text: String) throws -> [String: State] {
		var results: [String: State] = [:]
		for block in text.components(separatedBy: "\n\n") {
			var lines = block.split(separator: "\n", omittingEmptySubsequences: true)[...]
			guard let name = lines.popFirst() else {
				continue
			}
			var events: [String] = []
			while let line = lines.first, line.first == " " {
				lines.removeFirst()
				events.append(line.split(separator: " ").joined(separator: " "))
			}
			var state = try parseRegisters(lines.popFirst(), lines.popFirst(), name: name)
			state.events = events
			state.memory = []
			while let line = lines.popFirst() {
				state.memory.append(try parseMemoryBlock(line, name: name))
			}
			results[String(name)] = state
		}
		return results
	}

	private static func parseRegisters(_ registerLine: Substring?, _ stateLine: Substring?, name: Substring) throws -> State {
		let registers = (registerLine ?? "").split(separator: " ").compactMap { UInt16($0, radix: 16) }
		let fields = (stateLine ?? "").split(separator: " ")
		guard registers.count == 13, fields.count == 7,
			  let i = UInt8(fields[0], radix: 16), let r = UInt8(fields[1], radix: 16),
			  let im = UInt8(fields[4]), let tStates = Int(fields[6])
		else {
			throw ConformanceResourceError.malformed("registers for \(name)")
		}
		return State(
			af: registers[0], bc: registers[1], de: registers[2], hl: registers[3],
			afAlt: registers[4], bcAlt: registers[5], deAlt: registers[6], hlAlt: registers[7],
			ix: registers[8], iy: registers[9], sp: registers[10], pc: registers[11], memptr: registers[12],
			i: i, r: r,
			iff1: fields[2] != "0", iff2: fields[3] != "0",
			im: im,
			halted: fields[5] != "0",
			tStates: tStates,
			memory: []
		)
	}

	/// Memory blocks: `addr byte byte … -1`, with a final `-1` ending the list.
	private static func parseMemory(_ lines: inout ArraySlice<Substring>, name: Substring) throws -> [(address: UInt16, bytes: [UInt8])] {
		var blocks: [(address: UInt16, bytes: [UInt8])] = []
		while let line = lines.popFirst() {
			if line.trimmingCharacters(in: .whitespaces) == "-1" {
				return blocks
			}
			blocks.append(try parseMemoryBlock(line, name: name))
		}
		throw ConformanceResourceError.malformed("unterminated memory for \(name)")
	}

	private static func parseMemoryBlock(_ line: Substring, name: Substring) throws -> (address: UInt16, bytes: [UInt8]) {
		let fields = line.split(separator: " ")
		guard let first = fields.first, let address = UInt16(first, radix: 16), fields.last == "-1" else {
			throw ConformanceResourceError.malformed("memory block for \(name): \(line)")
		}
		let bytes = try fields.dropFirst().dropLast().map { field in
			guard let byte = UInt8(field, radix: 16) else {
				throw ConformanceResourceError.malformed("memory byte for \(name): \(field)")
			}
			return byte
		}
		return (address, bytes)
	}
}
