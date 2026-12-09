//
//  CoreZexTests.swift
//  Z80Tests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
import Z80Core

/// zexdoc and zexall on ``Z80CPU``. They take minutes, so they only run when
/// asked for, best in release:
///
///     ZEX=doc,all swift test -c release -Xswiftc -enable-testing --filter CoreZexTests
///
@Suite("Z80CPU zex conformance")
struct CoreZexTests {
/// The exercisers the `ZEX` environment variable asks for: doc, all, or
/// both.
///
	static let requested: Set<String> = Set(
		(ProcessInfo.processInfo.environment["ZEX"] ?? "")
			.split(separator: ",")
			.map { $0.trimmingCharacters(in: .whitespaces).lowercased() }
	)

	@Test("zexdoc: documented flags", .enabled(if: requested.contains("doc")))
	func zexdoc() throws {
		Self.expectAllPass(try CoreCPMRunner.run(program: conformanceResource("Zex/zexdoc.com")))
	}

	@Test("zexall: all flags", .enabled(if: requested.contains("all")))
	func zexall() throws {
		Self.expectAllPass(try CoreCPMRunner.run(program: conformanceResource("Zex/zexall.com")))
	}

// Expects an exerciser to have finished with no group failing.
//
// - Parameters:
//   - output: What the exerciser printed.
//
	private static func expectAllPass(_ output: String) {
		let failures = output.split(separator: "\n").filter { $0.contains("ERROR") }
		#expect(output.contains("Tests complete"), "Exerciser did not finish:\n\(output)")
		#expect(failures.isEmpty, "\(failures.count) group(s) failed:\n\(failures.joined(separator: "\n"))")
	}
}

/// Just enough CP/M to run the exercisers: the program at 0100h, BDOS print
/// calls handled in Swift, and a jump to 0000h ends the run.
///
enum CoreCPMRunner {
/// Where BDOS calls go: a `RET`, after the call is handled in Swift.
///
	static let bdosEntry: UInt16 = 0xFE00

/// Runs a CP/M program until it jumps to 0000h.
///
/// - Parameters:
///   - program: The program, loaded at 0100h.
///
/// - Returns: Everything it printed.
///
	static func run(program: Data) -> String {
		var bus = TestBus()
		bus.load(Array(program), at: 0x0100)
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
