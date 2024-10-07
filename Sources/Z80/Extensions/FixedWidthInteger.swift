//
//  FixedWidthInteger.swift
//  Z80
//
//  Created by Matt Cox on 02/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension FixedWidthInteger {
/// Rotate the bits of the integer left by the provided amount, returning a
/// modified integer.
///
/// Rotating the bits left by 1 for example would push all of the bits from
/// the least significant bit towards the most significant bit, and moving
/// the most significant bit to the least significant bit.
///
/// ```swift
/// let original: UInt8 = 0x10000010
/// let rotated = original.rotated(leftBy: 1)  // 0x00000011
/// ```
///
/// - Parameters:
///   - amount: The number of positions to move the bits to the left.
///
/// - Returns: The integer with the bits rotated.
///
	@inlinable
	func rotated<Count: BinaryInteger>(leftBy amount: Count) -> Self {
		let pattern = Magnitude(truncatingIfNeeded: self)
		let count = 0 &- Int(truncatingIfNeeded: amount)
		let complement = Self.bitWidth &- count
		return Self(truncatingIfNeeded: pattern &>> count | pattern &<< complement)
	}
	
/// Rotate the bits of the integer left by the provided amount.
///
/// Rotating the bits left by 1 for example would push all of the bits from
/// the least significant bit towards the most significant bit, and moving
/// the most significant bit to the least significant bit.
///
/// ```swift
/// var original: UInt8 = 0x10000010
/// original.rotate(leftBy: 1)  // 0x00000011
/// ```
///
/// - Parameters:
///   - amount: The number of positions to move the bits to the left.
///
	@inlinable
	mutating func rotate<Count: BinaryInteger>(leftBy amount: Count) {
		self = rotated(leftBy: amount)
	}
	
/// Rotate the bits of the integer right by the provided amount, returning a
/// modified integer.
///
/// Rotating the bits right by 1 for example would push all of the bits from
/// the most significant bit towards the least significant bit, and moving
/// the least significant bit to the most significant bit.
///
/// ```swift
/// let original: UInt8 = 0x00000011
/// let rotated = original.rotated(right: 1)  // 0x10000010
/// ```
///
/// - Parameters:
///   - amount: The number of positions to move the bits to the right.
///
/// - Returns: The integer with the bits rotated.
///
	@inlinable
	func rotated<Count: BinaryInteger>(rightBy amount: Count) -> Self {
		let pattern = Magnitude(truncatingIfNeeded: self)
		let count = Int(truncatingIfNeeded: amount)
		let complement = Self.bitWidth &- count
		return Self(truncatingIfNeeded: pattern &>> count | pattern &<< complement)
	}

/// Rotate the bits of the integer right by the provided amount.
///
/// Rotating the bits right by 1 for example would push all of the bits from
/// the most significant bit towards the least significant bit, and moving
/// the least significant bit to the most significant bit.
///
/// ```swift
/// var original: UInt8 = 0x00000011
/// original.rotated(right: 1)  // 0x10000010
/// ```
///
/// - Parameters:
///   - amount: The number of positions to move the bits to the right.
///
	@inlinable
	mutating func rotate<Count: BinaryInteger>(rightBy amount: Count) {
		self = rotated(rightBy: amount)
	}
}
