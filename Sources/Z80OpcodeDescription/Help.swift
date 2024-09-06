//
//  Help.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// Documentation describing some object.
///
public struct Help {
/// A long documentation string providing extensive help about the object.
///
	public let long: String
	
/// A short documentation string providing a brief overview of the object.
///
	public let short: String?
	
/// A longer string providing additional or secondary information about the
/// object.
///
	public let discussion: String?
	
/// Initialize the help.
///
/// - Parameters:
///   - long: A long documentation string providing extensive help about
///   some object.
///   - short: An optional short documentation string providing a brief
///   overview of some object.
///   - discussion: An optional longer string providing additional or
///   secondary information about some object.
///
	public init(_ long: String, short: String? = nil, discussion: String? = nil) {
		self.long = long
		self.short = short
		self.discussion = discussion
	}
}

extension Help: Codable {
	
}

extension Help: Sendable {

}
