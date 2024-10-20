//
//  Z80CompatibleMemoryBus.swift
//  Z80
//
//  Created by Matt Cox on 26/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Testing
@testable import Z80

/// A memory bus used for testing.
///
private struct TestingMemoryBus: Z80CompatibleMemoryBus {
	private let data: Data
	private var mutableData: Data
	
/// Initialize the memory bus from some initial data.
///
/// - Parameters:
///   - data: The initial state of the memory bus.
///
	init(_ data: Data) {
		self.data = data
		self.mutableData = data
	}
	
/// Initialize the memory bus from some initial values.
///
/// - Parameters:
///   - value: A sequence of values representing the initial state of the
///   memory bus.
///
	init<T: Sequence>(_ values: T) where T.Element == UInt8 {
		self.data = Data(values)
		self.mutableData = Data(values)
	}
	
/// Initialize the memory bus with cleared memory, reserved to the specified
/// size.
///
/// - Parameters:
///   - reserving: The amount of memory to reserve.
///
	init(reserving count: Int) {
		let count = max(0, count)
		self.data = Data(repeating: 0, count: count)
		self.mutableData = Data(repeating: 0, count: count)
	}
	
	func read(_ address: UInt16) -> UInt8 {
		mutableData[Int(address)]
	}
	
	mutating func write(_ address: UInt16, _ value: UInt8) {
		mutableData[Int(address)] = value
	}
	
/// Reset the memory bus back to the original unmodified state.
///
	mutating func reset() {
		mutableData = data
	}
}

@Suite("Z80CompatibleMemoryBus")
struct Z80CompatibleMemoryBusTests {
/// Tests writing a 16-bit value to a Z80 Compatible Memory Bus.
///
/// This mostly checks the memory layout is correct for the Z80 little
/// endian memory layout.
///
	@Test("Write 16-bit Value")
	func write16BitValue() async throws {
		// Write a 16-bit value 61525 to the memory bus. This should be stored
		// in little endian format, essentially reversing the byte order.
		//
		var bus = TestingMemoryBus(reserving: 2)
		bus.write(value: UInt16(0b1111000001010101), to: 0)
		
		// Test the first byte.
		//
		let first: UInt8 = bus.read(0)
		#expect(first == 0b01010101)
		
		// Test the second byte.
		//
		let second: UInt8 = bus.read(1)
		#expect(second == 0b11110000)
	}

/// Tests reading a 16-bit value from a Z80 Compatible Memory Bus.
///
/// This mostly checks the memory layout is correct for the Z80 little
/// endian memory layout.
///
	@Test("Read 16-bit Value")
	func read16BitValue() async throws {
		// Write two 8-bit values (85 and 240) to the memory bus.
		//
		var bus = TestingMemoryBus(reserving: 2)
		bus.write(0, UInt8(0b01010101))
		bus.write(1, UInt8(0b11110000))
		
		// Read the 16-bit value stored at the first memory address. It should
		// be value combining the bits in the two 8-bit values into a single
		// 16-bit value in little endian format.
		//
		let value = bus.read(valueOfType: UInt16.self, from: 0)
		#expect(value == 0b1111000001010101)
	}
}
