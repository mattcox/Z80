//
//  Flag.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

public enum Flag: CaseIterable {
/// Set if there was a carry after the most significant bit.
///
	case C
	
/// Indicates if the last operation was an addition or an subtraction.
///
/// The bit will be set if the operation was a subtraction.
///
	case N

/// Either the parity of the most recently computed result, or the
/// 2-compliment signed overflow.
///
	case P

/// Matches the third bit of the most recently computed result.
///
	case X

/// The half-carry of an addition/subtraction operation.
///
	case H

/// Matches the fifth bit of the most recently computed result.
///
	case Y

/// Set if the most recently computed result is zero.
///
	case Z

/// Set if the most recently computed result is negative.
///
	case S
	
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
