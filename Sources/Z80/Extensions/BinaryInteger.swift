//
//  BinaryInteger.swift
//  Z80
//
//  Created by Matt Cox on 01/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

extension BinaryInteger {
/// Get the data describing the memory layout of the binary integer.
///
/// - Warning: This assumes the host platform is little endian.
///
	var data: Data {
		Data(bytes)
	}
	
/// Get an array of bytes describing the memory layout of the the binary
/// integer.
///
/// - Warning: This assumes the host platform is little endian.
///
	var bytes: [UInt8] {
		let count = MemoryLayout<Self>.size
		
		var bitMask = Self.zero
		for i in 0..<8 {
			bitMask |= 1 << i
		}
		
		var bytes: [UInt8] = []
		for i in 0..<count {
			bytes.append(UInt8((self >> (i * 8)) & bitMask))
		}
		
		return bytes
	}
}
