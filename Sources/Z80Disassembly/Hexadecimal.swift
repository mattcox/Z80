//
//  Hexadecimal.swift
//  Z80Disassembly
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

/// Formats a value the way Z80 assemblers write hexadecimal: upper case, at
/// least two digits, with an `h` suffix, such as `0Ah` or `1234h`.
///
/// Signed values show their two's complement bits at their own width, so an
/// `Int8` displacement of -1 is `FFh`.
///
/// - Parameters:
///   - value: The value.
///
/// - Returns: The hex.
///
func hex<T: FixedWidthInteger>(_ value: T) -> String {
	let digits = String(T.Magnitude(truncatingIfNeeded: value), radix: 16, uppercase: true)
	return (digits.count < 2 ? "0" + digits : digits) + "h"
}

extension FixedWidthInteger {
/// The value's bytes in memory order, which is little-endian on the Z80.
///
	var bytes: [UInt8] {
		(0..<(Self.bitWidth / 8)).map { index in
			UInt8(truncatingIfNeeded: self >> (index * 8))
		}
	}
}
