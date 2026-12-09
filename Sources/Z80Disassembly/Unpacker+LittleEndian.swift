//
//  Unpacker+LittleEndian.swift
//  Z80Disassembly
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Pack

extension Unpacker {
/// Reads an integer one byte at a time, low byte first, as the Z80 stores it.
///
/// Packed opcodes are their machine-code bytes, so they must read back the
/// same way whatever byte order the unpacker uses for its own integers.
///
/// - Parameters:
///   - type: The integer type.
///
/// - Returns: The integer.
///
/// - Throws: ``PackError`` if the source runs out.
///
	mutating func unpackLittleEndian<T: FixedWidthInteger>(_ type: T.Type) throws -> T {
		var value = T.zero
		for index in 0..<(T.bitWidth / 8) {
			value |= T(truncatingIfNeeded: try unpack(UInt8.self)) << (index * 8)
		}
		return value
	}
}
