//
//  Argument.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// An argument used to modify how an opcode is executed.
///
public struct Argument {
/// A unique identifier for the opcode.
///
/// This identifier is not stored, and is generated at run time.
///
	public let id: UUID
	
/// The name of the argument.
///
	public let name: String
	
/// Documentation describing the purpose of the argument.
///
	public let help: Help
	
/// A token for the argument.
///
/// The token is usually extracted from the mnemonic, and provides
/// additional information about the data type used for the argument,
/// for example `d` is signed 8-bit integer, whereas `nn` is an unsigned
/// 16-bit integer.
///
	public let token: String
}

extension Argument {
/// The data type used by the argument.
///
/// This is determined by the token, and invalid tokens may cause this
/// to fail.
///
	var dataType: String {
		switch token {
			case "d":
				return "Int8"
			case "n":
				return "UInt8"
			case "nn":
				return "UInt16"
			case "(n)":
				return "UInt8"
			case "(nn)":
				return "UInt16"
			default:
				preconditionFailure("Invalid argument token: \(token)")
		}
	}
}

extension Argument: Codable {
	private enum CodingKeys: CodingKey {
		case name
		case help
		case token
	}
	
	public init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		self.id = UUID()
		self.name = try container.decode(String.self, forKey: .name)
		self.help = try container.decode(Help.self, forKey: .help)
		self.token = try container.decode(String.self, forKey: .token)
	}
	
	public func encode(to encoder: any Encoder) throws {
		var container = encoder.container(keyedBy: CodingKeys.self)
		try container.encode(name, forKey: .name)
		try container.encode(help, forKey: .help)
		try container.encode(token, forKey: .token)
	}
}

extension Argument: Sendable {
	
}
