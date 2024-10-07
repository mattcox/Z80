//
//  Flag.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// An identifier for a specific flag used for customizing operations on the
/// CPU.
///
public enum Flag: CaseIterable {
/// Set if there was a carry after the most significant bit.
///
	case carry
	
/// Indicates if the last operation was an addition or an subtraction.
///
/// The bit will be set if the operation was a subtraction.
///
	case addSubtract

/// Either the parity of the most recently computed result, or the
/// 2-compliment signed overflow.
///
	case parityOverflow

/// Matches the third bit of the most recently computed result.
///
	case bit3

/// The half-carry of an addition/subtraction operation.
///
	case halfCarry

/// Matches the fifth bit of the most recently computed result.
///
	case bit5

/// Set if the most recently computed result is zero.
///
	case zero

/// Set if the most recently computed result is negative.
///
	case sign
	
/// The number of bits to offset for the current identifier.
///
	var offset: UInt8 {
		guard let index = Flag.allCases.firstIndex(of: self) else {
			return 0
		}
		
		return UInt8(index)
	}
}

extension Flag: Sendable {

}
