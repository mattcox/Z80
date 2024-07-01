//
//  Data.swift
//  Z80
//
//  Created by Matt Cox on 28/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

extension Data {
/// Reads a integer of an arbitrary size from the `Data` object, at the
/// specified offset.
///
/// For example, to read a `UInt32` value of 4 bytes long from the data
/// object:
/// ```swift
/// let value: UInt32 = data.read(15)
/// ```
///
/// - Warning: This assumes the host platform is little endian.
///
/// - Parameters:
///   - offset: The offset in the `Data` object representing the start of
///   the value to read.
///
/// - Returns: The value read from the `Data` object.
///
	func read<T: BinaryInteger>(_ offset: Int) -> T {
		// The size of the object being read in bytes.
		//
		let size = MemoryLayout<T>.size
		
		// Read each byte, shift left and OR with the previous byte.
		//
		var value = T.zero
		var shift = size * 8
		for byteIndex in (0..<size).reversed() {
			let byte = UInt8(self[offset + byteIndex])
			for bitIndex in (0..<8).reversed() {
				shift -= 1
				value |= T(((byte >> bitIndex) & 0x01) != 0x0 ? 0x01 : 0x0) << shift
			}
		}
		
		return value
	}
}
