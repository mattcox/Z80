//
//  Flags.swift
//  Z80
//
//  Created by Matt Cox on 26/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// A set of flags that customizing operations on the CPU.
///
public struct Flags: OptionSet {
/// The raw value of the flags.
///
	public var rawValue: UInt8
	
/// Initialize the flags from a raw value.
///
/// - Parameters:
///   - rawValue: The raw flag value.
///
	public init(rawValue: UInt8) {
		self.rawValue = rawValue
	}
	
/// No flag values are set.
///
	public static let none: Flags = []

/// Set if there was a carry after the most significant bit.
///
	public static let carry: Flags = Flags(rawValue: 1 << Flag.carry.offset)

/// Indicates if the last operation was an addition or an subtraction.
///
/// The bit will be set if the operation was a subtraction.
///
	public static let addSubtract: Flags = Flags(rawValue: 1 << Flag.addSubtract.offset)

/// Either the parity of the most recently computed result, or the
/// 2-compliment signed overflow.
///
	public static let parityOverflow: Flags = Flags(rawValue: 1 << Flag.parityOverflow.offset)

/// Matches the third bit of the most recent operation that modified a flag.
///
	public static let bit3: Flags = Flags(rawValue: 1 << Flag.bit3.offset)

/// The half-carry of an addition/subtraction operation.
///
	public static let halfCarry: Flags = Flags(rawValue: 1 << Flag.halfCarry.offset)
	
/// Matches the fifth bit of the most recent operation that modified a flag.
///
	public static let bit5: Flags = Flags(rawValue: 1 << Flag.bit5.offset)
	
/// Set if the most recently computed result is zero.
///
	public static let zero: Flags = Flags(rawValue: 1 << Flag.zero.offset)
	
/// Set if the most recently computed result is negative.
///
	public static let sign: Flags = Flags(rawValue: 1 << Flag.sign.offset)
}

extension Flags {
/// Get and set the value of the provided flag.
///
/// - Parameters:
///   - flag: The flag to get or set.
///
/// - Returns: If the value is being read, the value of the flag is returned
/// as a boolean.
///
	subscript(flag: Flag) -> Bool {
		get {
			switch flag {
				case .carry:
					contains(.carry)
				case .addSubtract:
					contains(.addSubtract)
				case .parityOverflow:
					contains(.parityOverflow)
				case .bit3:
					contains(.bit3)
				case .halfCarry:
					contains(.halfCarry)
				case .bit5:
					contains(.bit5)
				case .zero:
					contains(.zero)
				case .sign:
					contains(.sign)
			}
		}
		set {
			switch flag {
				case .carry:
					if newValue {
						insert(.carry)
					}
					else {
						remove(.carry)
					}
				case .addSubtract:
					if newValue {
						insert(.addSubtract)
					}
					else {
						remove(.addSubtract)
					}
				case .parityOverflow:
					if newValue {
						insert(.parityOverflow)
					}
					else {
						remove(.parityOverflow)
					}
				case .bit3:
					if newValue {
						insert(.bit3)
					}
					else {
						remove(.bit3)
					}
				case .halfCarry:
					if newValue {
						insert(.halfCarry)
					}
					else {
						remove(.halfCarry)
					}
				case .bit5:
					if newValue {
						insert(.bit5)
					}
					else {
						remove(.bit5)
					}
				case .zero:
					if newValue {
						insert(.zero)
					}
					else {
						remove(.zero)
					}
				case .sign:
					if newValue {
						insert(.sign)
					}
					else {
						remove(.sign)
					}
			}
		}
	}
}

extension Flags: Sendable {
	
}

extension Flags: Codable {
	public init(from decoder: any Decoder) throws {
		let container = try decoder.singleValueContainer()
		self.init(rawValue: try container.decode(UInt8.self))
	}

	public func encode(to encoder: any Encoder) throws {
		var container = encoder.singleValueContainer()
		try container.encode(rawValue)
	}
}
