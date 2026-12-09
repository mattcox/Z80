//
//  FuseCase.swift
//  Z80Tests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

/// One Fuse test case: its starting state and what it should end as.
///
struct FuseCase {
/// The CPU and memory at one end of a case.
///
	struct State {
/// The main register pairs.
///
		var af: UInt16, bc: UInt16, de: UInt16, hl: UInt16

/// The alternate register pairs.
///
		var afAlt: UInt16, bcAlt: UInt16, deAlt: UInt16, hlAlt: UInt16

/// The index registers, stack pointer, program counter and MEMPTR.
///
		var ix: UInt16, iy: UInt16, sp: UInt16, pc: UInt16, memptr: UInt16

/// The interrupt vector base and refresh counter.
///
		var i: UInt8, r: UInt8

/// The interrupt flip-flops.
///
		var iff1: Bool, iff2: Bool

/// The interrupt mode.
///
		var im: UInt8

/// Whether the CPU is halted.
///
		var halted: Bool

/// T-states: the most to run for an initial state, those run for an
/// expected one.
///
		var tStates: Int

/// Memory that differs from ``FuseCase/fillPattern``: runs of bytes and
/// where they start.
///
		var memory: [(address: UInt16, bytes: [UInt8])]

/// Bus events, for expected states only: `"4 MR 0000 00"`, with
/// Fuse's spacing collapsed.
///
		var events: [String] = []
	}

/// The case's name, such as "ed4b".
///
	let name: String

/// The state to start from.
///
	let initial: State

/// The state to end at.
///
	let expected: State

/// Fuse fills memory with this repeating pattern before loading a case.
///
	static let fillPattern: [UInt8] = [0xDE, 0xAD, 0xBE, 0xEF]
}

extension FuseCase {
/// Every case in the bundled Fuse test files.
///
/// - Returns: The cases, in file order.
///
/// - Throws: ``ConformanceResourceError`` if a file is missing or malformed.
///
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

/// The cases listed in `known-failures.txt`, which are allowed to fail.
///
/// - Returns: Their names. Empty if there is no list.
///
	static func knownFailures() -> Set<String> {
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

// A test resource as text.
//
// - Parameters:
//   - path: The path within `Resources`.
//
// - Returns: The file's text.
//
// - Throws: ``ConformanceResourceError/missing(_:)`` if there is no such file.
//
	private static func text(of path: String) throws -> String {
		String(decoding: try conformanceResource(path), as: UTF8.self)
	}

// `tests.in`: name, register line, state line, memory blocks, `-1`.
//
// - Parameters:
//   - text: The file's text.
//
// - Returns: Each case's name and initial state, in file order.
//
// - Throws: ``ConformanceResourceError/malformed(_:)`` if the text is malformed.
//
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

// `tests.expected`: name, indented bus events, register line, state
// line, memory blocks (each ending `-1`), then a blank line.
//
// - Parameters:
//   - text: The file's text.
//
// - Returns: Each case's expected state, by name.
//
// - Throws: ``ConformanceResourceError/malformed(_:)`` if the text is malformed.
//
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

// Parses a case's register line (13 hex words) and state line (I, R,
// IFF1, IFF2, IM, halted, T-states).
//
// - Parameters:
//   - registerLine: The register line.
//   - stateLine: The state line.
//   - name: The case's name, for errors.
//
// - Returns: The state, with no memory.
//
// - Throws: ``ConformanceResourceError/malformed(_:)`` if either line is.
//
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

// Memory blocks: `addr byte byte … -1`, with a final `-1` ending the list.
//
// - Parameters:
//   - lines: The lines, advanced past the list.
//   - name: The case's name, for errors.
//
// - Returns: The blocks.
//
// - Throws: ``ConformanceResourceError/malformed(_:)`` if a block is, or the list
// has no end.
//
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

// Parses one memory block: an address, bytes, then `-1`.
//
// - Parameters:
//   - line: The line.
//   - name: The case's name, for errors.
//
// - Returns: Where the block starts, and its bytes.
//
// - Throws: ``ConformanceResourceError/malformed(_:)`` if the line is.
//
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
