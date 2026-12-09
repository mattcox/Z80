//
//  OpcodeByteSource.swift
//  Z80Disassembly
//
//  Created by Matt Cox on 06/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

/// Somewhere the opcode decoders can read instruction bytes from.
///
/// The decoders are generic over this, so they specialise to straight-line
/// shifts for the CPU's ``OpcodeWindow``, which lives on the stack and never
/// allocates.
///
package protocol OpcodeByteSource {
/// Reads a little-endian integer at `offset`, then advances `offset` past it.
///
/// - Parameters:
///   - offset: Where to read, advanced past the integer.
///
/// - Returns: The integer.
///
	func read<T: FixedWidthInteger>(_ offset: inout Int) -> T
}

/// The (up to) four bytes of one instruction, packed into a `UInt32`.
///
/// No Z80 instruction is longer than four bytes, so this is always enough to
/// decode one, including prefixes, displacement and operands.
///
package struct OpcodeWindow: OpcodeByteSource {
/// The instruction bytes, first byte in the lowest 8 bits.
///
	package let bytes: UInt32

/// Initialize a new window from four bytes.
///
/// - Parameters:
///   - byte0: The instruction's first byte.
///   - byte1: The second byte.
///   - byte2: The third byte.
///   - byte3: The fourth byte.
///
	package init(_ byte0: UInt8, _ byte1: UInt8, _ byte2: UInt8, _ byte3: UInt8) {
		bytes = UInt32(byte0)
			| UInt32(byte1) << 8
			| UInt32(byte2) << 16
			| UInt32(byte3) << 24
	}

	@inline(__always)
	package func read<T: FixedWidthInteger>(_ offset: inout Int) -> T {
		assert(offset + MemoryLayout<T>.size <= 4, "Read past the end of a 4-byte opcode window")
		let value = T(truncatingIfNeeded: bytes >> UInt32(offset * 8))
		offset += MemoryLayout<T>.size
		return value
	}
}
