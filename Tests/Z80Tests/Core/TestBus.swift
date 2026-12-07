//
//  TestBus.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Z80Core

/// 64 KiB of flat RAM wired to a ``Z80CPU``, with knobs for the
/// machine-facing signals and an optional log of every bus event in the
/// format of Fuse's `tests.expected`.
struct TestBus: Z80Bus {
	var memory: [UInt8]

	/// When set, every bus event is appended to ``events``.
	var recordsEvents = false
	var events: [String] = []

	/// The byte the bus answers an interrupt acknowledge with.
	var interruptDataBus: UInt8 = 0xFF
	/// Extra T-states added to every M1 cycle (as on the MSX).
	var opcodeFetchWaitStates = 0
	/// How many times `RETI` has run.
	var returnFromInterruptCount = 0
	/// Port writes, in order.
	var portWrites: [(port: UInt16, value: UInt8)] = []

	init(memory: [UInt8] = Array(repeating: 0, count: 65_536)) {
		precondition(memory.count == 65_536, "Test memory must be 64 KiB")
		self.memory = memory
	}

	/// Loads bytes at an address.
	mutating func load(_ bytes: [UInt8], at address: UInt16) {
		for (offset, byte) in bytes.enumerated() {
			memory[Int(address &+ UInt16(offset))] = byte
		}
	}

	mutating func fetchOpcode(_ address: UInt16, at cycle: Int) -> UInt8 {
		let value = memory[Int(address)]
		log(cycle + 4, "MR", address, value)
		return value
	}

	mutating func read(_ address: UInt16, at cycle: Int) -> UInt8 {
		let value = memory[Int(address)]
		log(cycle + 3, "MR", address, value)
		return value
	}

	mutating func write(_ address: UInt16, _ value: UInt8, at cycle: Int) {
		memory[Int(address)] = value
		log(cycle + 3, "MW", address, value)
	}

	/// Reads return the port's high byte, as in the Fuse test harness.
	mutating func input(_ port: UInt16, at cycle: Int) -> UInt8 {
		let value = UInt8(port >> 8)
		logPortCycle(port, at: cycle) {
			$0.log(cycle + 1, "PR", port, value)
		}
		return value
	}

	mutating func output(_ port: UInt16, _ value: UInt8, at cycle: Int) {
		portWrites.append((port, value))
		logPortCycle(port, at: cycle) {
			$0.log(cycle + 1, "PW", port, value)
		}
	}

	/// Fuse's harness logs port contention points (`PC`) in the ZX
	/// Spectrum's pattern: one at the start if the high byte looks like
	/// contended memory (`4000`-`7FFF`), then, after the access, one for an
	/// even (ULA) port, or one per T-state for an odd port with a contended
	/// high byte. Recreating it from the cycle's start T-state shows a bus
	/// can apply Spectrum I/O contention through ``Z80Bus/ioWaitStates(_:at:)``.
	private mutating func logPortCycle(_ port: UInt16, at cycle: Int, access: (inout TestBus) -> Void) {
		let highByteContended = port & 0xC000 == 0x4000
		if highByteContended {
			log(cycle, "PC", port)
		}
		access(&self)
		if port & 0x0001 == 0 {
			log(cycle + 1, "PC", port)
		}
		else if highByteContended {
			for offset in 1...3 {
				log(cycle + offset, "PC", port)
			}
		}
	}

	/// Fuse logs a contention point (`MC`) before every memory cycle and
	/// every internal T-state with an address on the bus.
	mutating func memoryWaitStates(_ address: UInt16, at cycle: Int) -> Int {
		log(cycle, "MC", address)
		return 0
	}

	mutating func opcodeFetchWaitStates(_ address: UInt16, at cycle: Int) -> Int {
		memoryWaitStates(address, at: cycle) + opcodeFetchWaitStates
	}

	mutating func acknowledgeInterrupt(at cycle: Int) -> UInt8 {
		interruptDataBus
	}

	mutating func didReturnFromInterrupt(at cycle: Int) {
		returnFromInterruptCount += 1
	}

	private mutating func log(_ cycle: Int, _ kind: String, _ address: UInt16, _ value: UInt8? = nil) {
		guard recordsEvents else {
			return
		}
		var event = "\(cycle) \(kind) \(hex(address, digits: 4))"
		if let value {
			event += " \(hex(value, digits: 2))"
		}
		events.append(event)
	}
}

func hex<T: BinaryInteger>(_ value: T, digits: Int) -> String {
	let text = String(value, radix: 16)
	return String(repeating: "0", count: max(0, digits - text.count)) + text
}
