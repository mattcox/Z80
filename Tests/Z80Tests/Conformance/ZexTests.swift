//
//  ZexTests.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
@testable import Z80

/// Runs Frank Cringle's Z80 instruction exercisers.
///
/// zexdoc checks every instruction's documented flags; zexall checks all flags,
/// including the undocumented bits 3 and 5. Each runs billions of instructions,
/// so they are opt-in and should be run in release:
///
///     ZEX=doc swift test -c release -Xswiftc -enable-testing --filter ZexTests
///     ZEX=all swift test -c release -Xswiftc -enable-testing --filter ZexTests
///     ZEX=doc,all …
///
/// They are CP/M programs, so a tiny CP/M stand-in is provided: the program is
/// loaded at 0100h, BDOS calls (CALL 0005h) for "print character" and "print
/// string" are handled in Swift, and a jump to 0000h ends the run.
@Suite("Zex conformance")
struct ZexTests {
	static let requested: Set<String> = Set(
		(ProcessInfo.processInfo.environment["ZEX"] ?? "")
			.split(separator: ",")
			.map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
	)

	@Test("zexdoc: documented flags", .enabled(if: requested.contains("doc")))
	func zexdoc() throws {
		try Self.expectAllPass(try CPMRunner.run(program: conformanceResource("Zex/zexdoc.com")))
	}

	@Test("zexall: all flags", .enabled(if: requested.contains("all")))
	func zexall() throws {
		try Self.expectAllPass(try CPMRunner.run(program: conformanceResource("Zex/zexall.com")))
	}

	private static func expectAllPass(_ output: String) {
		let failures = output.split(separator: "\n").filter { $0.contains("ERROR") }
		#expect(output.contains("Tests complete"), "Exerciser did not finish:\n\(output)")
		#expect(failures.isEmpty, "\(failures.count) group(s) failed:\n\(failures.joined(separator: "\n"))")
	}
}

/// Just enough CP/M to run the exercisers.
enum CPMRunner {
	/// Where BDOS calls land. 0005h jumps here, and (0006h) gives the
	/// programs their top of stack.
	static let bdosEntry: UInt16 = 0xFE00

	static func run(program: Data) throws -> String {
		var memory = [UInt8](repeating: 0, count: 65_536)
		memory.replaceSubrange(0x100..<(0x100 + program.count), with: program)
		memory[0x0005] = 0xC3                       // JP bdosEntry
		memory[0x0006] = UInt8(bdosEntry & 0xFF)
		memory[0x0007] = UInt8(bdosEntry >> 8)
		memory[Int(bdosEntry)] = 0xC9               // RET, once the call is handled

		let machine = ConformanceMachine(memory: memory)
		let cpu = machine.processor
		cpu.registers.PC.value = 0x0100
		cpu.registers.SP.value = bdosEntry

		var output = ""
		var line = ""
		func emit(_ byte: UInt8) {
			let character = Character(Unicode.Scalar(byte))
			if character == "\n" {
				print(line) // progress: one line per test group
				line = ""
			}
			else if character != "\r" {
				line.append(character)
			}
			output.append(character)
		}

		while true {
			let pc = cpu.registers.PC.value
			if pc == 0x0000 {
				break // warm boot: the program has finished
			}
			if pc == bdosEntry {
				switch cpu.registers.C.value {
					case 2: // print the character in E
						emit(cpu.registers.E.value)
					case 9: // print the "$"-terminated string at DE
						var address = cpu.registers.DE.value
						while machine.memory.read(address) != UInt8(ascii: "$") {
							emit(machine.memory.read(address))
							address &+= 1
						}
					default:
						break
				}
			}
			_ = try cpu.step(using: machine)
		}

		if !line.isEmpty {
			print(line)
		}
		return output
	}
}
