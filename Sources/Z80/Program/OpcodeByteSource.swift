//
//  OpcodeByteSource.swift
//  Z80
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Z80OpcodeDescription

/// Somewhere the opcode decoders can read instruction bytes from.
///
/// The decoders are generic over this, so the disassembler can keep decoding
/// from `Data`, while the CPU decodes from an ``OpcodeWindow`` that lives on
/// the stack and never allocates.
protocol OpcodeByteSource {
/// Reads a little-endian integer at `offset`, then advances `offset` past it.
	func read<T: FixedWidthInteger>(_ offset: inout Int) -> T
}

extension Data: OpcodeByteSource {
}

/// The (up to) four bytes of one instruction, packed into a `UInt32`.
///
/// No Z80 instruction is longer than four bytes, so this is always enough to
/// decode one, including prefixes, displacement and operands.
struct OpcodeWindow: OpcodeByteSource {
/// The instruction bytes, first byte in the lowest 8 bits.
	let bytes: UInt32

	init(_ byte0: UInt8, _ byte1: UInt8, _ byte2: UInt8, _ byte3: UInt8) {
		bytes = UInt32(byte0)
			| UInt32(byte1) << 8
			| UInt32(byte2) << 16
			| UInt32(byte3) << 24
	}

	@inline(__always)
	func read<T: FixedWidthInteger>(_ offset: inout Int) -> T {
		assert(offset + MemoryLayout<T>.size <= 4, "Read past the end of a 4-byte opcode window")
		let value = T(truncatingIfNeeded: bytes >> UInt32(offset * 8))
		offset += MemoryLayout<T>.size
		return value
	}
}
