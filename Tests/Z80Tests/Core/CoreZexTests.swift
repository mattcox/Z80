//
//  CoreZexTests.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
import Z80Core

/// zexdoc and zexall on ``Z80CPU``. Opt-in like ``ZexTests``, with their
/// own keys; run in release:
///
///     ZEX=core-doc,core-all swift test -c release -Xswiftc -enable-testing --filter CoreZexTests
@Suite("Z80CPU zex conformance")
struct CoreZexTests {
	@Test("zexdoc: documented flags", .enabled(if: ZexTests.requested.contains("core-doc")))
	func zexdoc() throws {
		try Self.expectAllPass(try CoreCPMRunner.run(program: conformanceResource("Zex/zexdoc.com")))
	}

	@Test("zexall: all flags", .enabled(if: ZexTests.requested.contains("core-all")))
	func zexall() throws {
		try Self.expectAllPass(try CoreCPMRunner.run(program: conformanceResource("Zex/zexall.com")))
	}

	private static func expectAllPass(_ output: String) {
		let failures = output.split(separator: "\n").filter { $0.contains("ERROR") }
		#expect(output.contains("Tests complete"), "Exerciser did not finish:\n\(output)")
		#expect(failures.isEmpty, "\(failures.count) group(s) failed:\n\(failures.joined(separator: "\n"))")
	}
}

/// ``CPMRunner`` for ``Z80CPU``: the program at 0100h, BDOS print calls
/// handled in Swift, and a jump to 0000h ends the run.
enum CoreCPMRunner {
	static func run(program: Data) throws -> String {
		var bus = TestBus()
		bus.load(Array(program), at: 0x0100)
		let bdosEntry = CPMRunner.bdosEntry
		bus.load([0xC3, UInt8(bdosEntry & 0xFF), UInt8(bdosEntry >> 8)], at: 0x0005) // JP bdosEntry
		bus.load([0xC9], at: bdosEntry) // RET, once the call is handled

		var cpu = Z80CPU()
		cpu.pc = 0x0100
		cpu.sp = bdosEntry

		var output = ""
		var line = ""
		func emit(_ byte: UInt8) {
			let character = Character(Unicode.Scalar(byte))
			if character == "\n" {
				print(line)
				line = ""
			}
			else if character != "\r" {
				line.append(character)
			}
			output.append(character)
		}

		while cpu.pc != 0x0000 {
			if cpu.pc == bdosEntry {
				switch cpu.c {
					case 2:
						emit(cpu.e)
					case 9:
						var address = cpu.de
						while bus.memory[Int(address)] != UInt8(ascii: "$") {
							emit(bus.memory[Int(address)])
							address &+= 1
						}
					default:
						break
				}
			}
			cpu.step(&bus)
		}

		if !line.isEmpty {
			print(line)
		}
		return output
	}
}
