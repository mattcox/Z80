//
//  CoreSignalTests.swift
//  Z80Tests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Testing
import Z80Core

/// The signals a machine uses to drive a ``Z80CPU``, each on a bare
/// ``TestBus``: what any machine (not just the Spectrum) needs from it.
///
@Suite("Z80CPU machine signals")
struct CoreSignalTests {
// A CPU at `0x8000` with the stack at `0xF000`, running NOPs.
//
// - Returns: The CPU, and a bus of NOPs.
//
	private func makeCPU() -> (Z80CPU, TestBus) {
		var cpu = Z80CPU()
		cpu.pc = 0x8000
		cpu.sp = 0xF000
		return (cpu, TestBus())
	}

	@Test("NMI pushes PC, jumps to 0066h, keeps IFF2, and RETN restores IFF1")
	func nonMaskableInterrupt() {
		var (cpu, bus) = makeCPU()
		bus.load([0xED, 0x45], at: 0x0066) // RETN
		cpu.iff1 = true
		cpu.iff2 = true

		cpu.requestNonMaskableInterrupt()
		let cycles = cpu.step(&bus)

		#expect(cycles == 11)
		#expect(cpu.pc == 0x0066)
		#expect(cpu.sp == 0xEFFE)
		#expect(bus.memory[0xEFFE] == 0x00 && bus.memory[0xEFFF] == 0x80)
		#expect(!cpu.iff1)
		#expect(cpu.iff2)
		#expect(!cpu.isNonMaskableInterruptPending)

		cpu.step(&bus) // RETN
		#expect(cpu.pc == 0x8000)
		#expect(cpu.iff1)
	}

	@Test("NMI is taken even with interrupts disabled")
	func nonMaskableInterruptIgnoresIFF1() {
		var (cpu, bus) = makeCPU()
		cpu.requestNonMaskableInterrupt()
		cpu.step(&bus)
		#expect(cpu.pc == 0x0066)
	}

	@Test("INT is a level: taken while held, not once dropped")
	func interruptLevel() {
		var (cpu, bus) = makeCPU()
		cpu.interruptMode = 1
		cpu.iff1 = true
		cpu.iff2 = true

		cpu.interruptLine = true
		cpu.interruptLine = false // dropped before the CPU looked
		cpu.step(&bus)
		#expect(cpu.pc == 0x8001, "A dropped INT shouldn't be taken")

		cpu.interruptLine = true
		let cycles = cpu.step(&bus)
		#expect(cycles == 13)
		#expect(cpu.pc == 0x0038)
		#expect(!cpu.iff1 && !cpu.iff2)

		// Still held, but interrupts are now disabled: not taken again.
		//
		cpu.step(&bus)
		#expect(cpu.pc == 0x0039)
	}

	@Test("IM 0 executes the byte the bus supplies")
	func interruptModeZero() {
		var (cpu, bus) = makeCPU()
		bus.interruptDataBus = 0xD7 // RST 10h
		cpu.interruptMode = 0
		cpu.iff1 = true
		cpu.interruptLine = true

		let cycles = cpu.step(&bus)
		#expect(cycles == 13)
		#expect(cpu.pc == 0x0010)
		#expect(bus.memory[0xEFFE] == 0x00 && bus.memory[0xEFFF] == 0x80)
	}

	@Test("IM 2 reads the vector from I and the byte the bus supplies")
	func interruptModeTwo() {
		var (cpu, bus) = makeCPU()
		bus.load([0x34, 0x12], at: 0x3B20) // the vector: 1234h
		bus.interruptDataBus = 0x20
		cpu.i = 0x3B
		cpu.interruptMode = 2
		cpu.iff1 = true
		cpu.interruptLine = true

		let cycles = cpu.step(&bus)
		#expect(cycles == 19)
		#expect(cpu.pc == 0x1234)
	}

	@Test("EI delays acceptance until after the next instruction")
	func enableInterruptsDelay() {
		var (cpu, bus) = makeCPU()
		bus.load([0xFB, 0x00, 0x00], at: 0x8000) // EI; NOP; NOP
		cpu.interruptMode = 1
		cpu.interruptLine = true

		cpu.step(&bus) // EI
		#expect(cpu.iff1)
		cpu.step(&bus) // NOP: still too soon
		#expect(cpu.pc == 0x8002)
		cpu.step(&bus) // now taken
		#expect(cpu.pc == 0x0038)
	}

	@Test("An interrupt straight after LD A,I or LD A,R clears the P/V flag it copied from IFF2", arguments: [UInt8(0x57), 0x5F])
	func interruptAfterIFF2Read(opcode: UInt8) {
		var (cpu, bus) = makeCPU()
		bus.load([0xED, opcode, 0xED, opcode], at: 0x8000)
		cpu.interruptMode = 1
		cpu.iff1 = true
		cpu.iff2 = true

		// Without an interrupt, P/V shows IFF2.
		//
		cpu.step(&bus)
		#expect(cpu.f & 0x04 != 0)

		// One instruction later the flag is safe: the next LD A,R sets it
		// again, and only an interrupt straight after clears it.
		//
		cpu.step(&bus)
		#expect(cpu.f & 0x04 != 0)
		cpu.interruptLine = true
		cpu.step(&bus)
		#expect(cpu.pc == 0x0038)
		#expect(cpu.f & 0x04 == 0)
	}

	@Test("An interrupt one instruction after LD A,R leaves its P/V flag alone")
	func interruptLaterThanIFF2Read() {
		var (cpu, bus) = makeCPU()
		bus.load([0xED, 0x5F, 0x00], at: 0x8000) // LD A,R; NOP
		cpu.interruptMode = 1
		cpu.iff1 = true
		cpu.iff2 = true
		cpu.step(&bus)
		cpu.step(&bus)
		cpu.interruptLine = true
		cpu.step(&bus)
		#expect(cpu.pc == 0x0038)
		#expect(cpu.f & 0x04 != 0)
	}

	@Test("An interrupt ends HALT and returns past it")
	func haltEndsOnInterrupt() {
		var (cpu, bus) = makeCPU()
		bus.load([0x76], at: 0x8000) // HALT
		cpu.interruptMode = 1
		cpu.iff1 = true

		cpu.step(&bus)
		cpu.step(&bus)
		#expect(cpu.isHalted)
		#expect(cpu.pc == 0x8000)

		cpu.interruptLine = true
		cpu.step(&bus)
		#expect(!cpu.isHalted)
		#expect(cpu.pc == 0x0038)
		#expect(bus.memory[0xEFFE] == 0x01 && bus.memory[0xEFFF] == 0x80, "Returns to the instruction after HALT")
	}

	@Test("M1 wait states from the bus add to every instruction's timing")
	func opcodeFetchWaitStates() {
		var (cpu, bus) = makeCPU()
		bus.load([0x00, 0x3E, 0x42, 0xDD, 0x21, 0x00, 0x00], at: 0x8000) // NOP; LD A,42h; LD IX,0
		bus.opcodeFetchWaitStates = 1

		#expect(cpu.step(&bus) == 5)  // one M1
		#expect(cpu.step(&bus) == 8)  // one M1 and a read
		#expect(cpu.step(&bus) == 16) // two M1s (prefix and opcode) and two reads
	}

	@Test("RETI is reported to the bus; RETN isn't")
	func returnFromInterruptIsReported() {
		var (cpu, bus) = makeCPU()
		bus.load([0xED, 0x4D, 0xED, 0x45], at: 0x8000) // RETI ... RETN
		bus.load([0x02, 0x80], at: 0xF000) // RETI returns to 8002h

		cpu.step(&bus)
		#expect(cpu.pc == 0x8002)
		#expect(bus.returnFromInterruptCount == 1)

		cpu.step(&bus)
		#expect(bus.returnFromInterruptCount == 1)
	}

	@Test("Undefined ED opcodes are 8 T-state NOPs, not errors")
	func undefinedExtendedOpcodes() {
		var (cpu, bus) = makeCPU()
		bus.load([0xED, 0x00, 0xED, 0xFF], at: 0x8000)
		#expect(cpu.step(&bus) == 8)
		#expect(cpu.step(&bus) == 8)
		#expect(cpu.pc == 0x8004)
	}

	@Test("Z80Core names no machine: no Spectrum, ZX, ULA or tape")
	func coreIsMachineIndependent() throws {
		let sources = URL(fileURLWithPath: #filePath)
			.deletingLastPathComponent() // Core
			.deletingLastPathComponent() // Z80Tests
			.deletingLastPathComponent() // Tests
			.deletingLastPathComponent() // package root
			.appending(path: "Sources/Z80Core")
		let files = try FileManager.default.contentsOfDirectory(at: sources, includingPropertiesForKeys: nil)
			.filter { $0.pathExtension == "swift" }
		#expect(!files.isEmpty)

		let forbidden = ["spectrum", "zx", "ula", "tape"]
		for file in files {
			let words = try String(contentsOf: file, encoding: .utf8)
				.lowercased()
				.split { !$0.isLetter }
			for word in forbidden {
				#expect(!words.contains(Substring(word)), "\(file.lastPathComponent) mentions \(word)")
			}
		}
	}
}
