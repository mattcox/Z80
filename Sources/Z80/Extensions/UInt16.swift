//
//  UInt16.swift
//  Z80
//
//  Created by Matt Cox on 28/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension UInt16 {
/// Read the high 8 bits in the `UInt16`.
///
/// For example if the `UInt16` is `b0000000011111111` the returned `UInt8`
/// will contain bits `b11111111`.
///
/// - Warning: This assumes the host platform is little endian.
///
	var high: UInt8 {
		UInt8(self & 0xff)
	}
	
/// Read the low 8 bits in the `UInt16`.
///
/// For example if the `UInt16` is `b0000000011111111` the returned `UInt8`
/// will contain bits `b00000000`.
///
/// - Warning: This assumes the host platform is little endian.
///
	var low: UInt8 {
		UInt8((self >> 8) & 0xff)
	}
	
/// Initialize a `UInt16` from two `UInt8` values representing the high and
/// low bits.
///
/// For example, if the high bits are `b11111111` and the low bits are
/// `b00000000`, then the `UInt16` would have the bits `b0000000011111111`.
///
/// - Warning: This assumes the host platform is little endian.
///
/// - Parameters:
///   - high: The high bits in the `UInt16`.
///   - low: The low bits in the `UInt16`.
///
	init(high: UInt8, low: UInt8) {
		self = (UInt16(low) << 8) | UInt16(high)
	}
}
