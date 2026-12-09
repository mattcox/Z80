//
//  BinaryInteger.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 01/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

extension BinaryInteger {	
/// Get an array of bytes describing the memory layout of the the binary
/// integer.
///
	public var bytes: [UInt8] {
		let count = MemoryLayout<Self>.size

		var bytes: [UInt8] = []
		for i in 0..<count {
			bytes.append(UInt8(truncatingIfNeeded: self >> (i * 8)))
		}
		
		return bytes
	}
}
