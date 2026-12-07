//
//  ConformanceMachine.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
@testable import Z80

/// A bare Z80 with 64 KiB of flat RAM, used to run third-party conformance
/// suites against the CPU core.
final class ConformanceMachine: Z80CompatibleVirtualMachine {
	let processor = Z80()
	var memory: any Z80CompatibleMemoryBus
	var ports: any Z80CompatibleIOBus

	init(memory: [UInt8]) {
		self.memory = FlatMemory(bytes: memory)
		self.ports = HighByteEchoPorts()
	}

	func reset() {
		processor.reset()
		memory.reset()
		ports.reset()
	}
}

/// 64 KiB of RAM with no ROM and no contention.
struct FlatMemory: Z80CompatibleMemoryBus {
	private(set) var bytes: [UInt8]

	init(bytes: [UInt8]) {
		precondition(bytes.count == 65_536, "Flat memory must be exactly 64 KiB")
		self.bytes = bytes
	}

	func read(_ address: UInt16) -> UInt8 {
		bytes[Int(address)]
	}

	mutating func write(_ address: UInt16, _ value: UInt8) {
		bytes[Int(address)] = value
	}

	mutating func reset() {
		bytes = Array(repeating: 0, count: 65_536)
	}
}

/// Port reads return the high byte of the port address, and writes are
/// ignored. This is what the Fuse test harness does, and is harmless for
/// zexdoc/zexall, which never touch ports.
struct HighByteEchoPorts: Z80CompatibleIOBus {
	func read(_ address: UInt16) -> UInt8 {
		UInt8(address >> 8)
	}

	mutating func write(_ address: UInt16, _ value: UInt8) {
	}

	mutating func reset() {
	}
}

/// Loads a file from the test bundle's `Resources` folder.
func conformanceResource(_ path: String) throws -> Data {
	guard let url = Bundle.module.url(forResource: "Resources/" + path, withExtension: nil) else {
		throw ConformanceResourceError.missing(path)
	}
	return try Data(contentsOf: url)
}

enum ConformanceResourceError: Error, CustomStringConvertible {
	case missing(String)
	case malformed(String)

	var description: String {
		switch self {
			case .missing(let path): "Missing test resource \(path)"
			case .malformed(let detail): "Malformed test resource: \(detail)"
		}
	}
}
