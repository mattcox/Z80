//
//  Z80CompatibleMemoryBus.swift
//  Z80
//
//  Created by Matt Cox on 07/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// A memory bus configured for use with the Z80 CPU.
///
public protocol Z80CompatibleMemoryBus: MemoryBus where Address == UInt16, Value == UInt8 {
	
}

extension Z80CompatibleMemoryBus {
/// Read a single value of the specified type at the specified address.
///
/// - Parameters:
///   - valueOfType: The value type to read.
///   - address: The address to read.
///
/// - Returns: The value at the specified address.
///
	public func read<T: FixedWidthInteger>(valueOfType: T.Type, from address: UInt16) -> T {
		let byteCount = UInt16(MemoryLayout<T>.size)
		var value = T.zero
		for i in 0..<byteCount {
			let byte: UInt8 = read(address + i)
			value |= T(byte) << (i * 8)
		}
		return value
	}
	
/// Write a single value to the specified address.
///
/// - Parameters:
///   - value: The value to write at the specified address.
///   - address: The address to write to.
///
	public mutating func write<T: FixedWidthInteger>(value: T, to address: UInt16) {
		let byteCount = UInt16(MemoryLayout<T>.size)
		for i in 0..<byteCount {
			let byte = UInt8((value >> (i * 8)) & 0xFF)
			write(address + i, byte)
		}
	}
}
