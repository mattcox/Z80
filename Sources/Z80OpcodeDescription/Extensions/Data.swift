//
//  Data.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 28/06/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

extension Data {
/// Reads a integer of an arbitrary size from the `Data` object, at the
/// specified offset.
///
/// For example, to read a `UInt32` value of 4 bytes long from the data
/// object at offset 15:
/// ```swift
/// let value: UInt32 = data.read(15)
/// ```
///
/// - Parameters:
///   - offset: The offset in the `Data` object representing the start of
///   the value to read.
///
/// - Returns: The value read from the `Data` object.
///
	public func read<T: FixedWidthInteger>(_ offset: Int) -> T {
		let size = MemoryLayout<T>.size
		precondition(size <= MemoryLayout<UInt64>.size, "Unsupported integer width: \(size) bytes")

		var raw: UInt64 = 0
		for byteIndex in 0..<size {
			raw |= UInt64(self[offset + byteIndex]) << (byteIndex * 8)
		}

		return T(truncatingIfNeeded: raw)
	}
	
/// Reads a integer of an arbitrary size from the `Data` object, at the
/// specified offset.
///
/// The offset will be incremented by the size of the data being read.
///
/// For example, to read a `UInt32` value of 4 bytes long from the data
/// object at offset 15:
/// ```swift
/// var offset: Int = 15
/// let value: UInt32 = data.read(&offset)
/// print(offset) // 19
/// ```
///
/// - Parameters:
///   - offset: The offset in the `Data` object representing the start of
///   the value to read. This will be incremented by the size of the value
///   read.
///
/// - Returns: The value read from the `Data` object.
///
	public func read<T: FixedWidthInteger>(_ offset: inout Int) -> T {
		let offsetValue = offset
		let value: T = self.read(offsetValue)
		offset += MemoryLayout<T>.size
		return value
	}
}
