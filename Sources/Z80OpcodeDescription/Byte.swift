//
//  Byte.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

/// A component used to describe the byte structure of an opcode.
///
public enum Byte {
/// The byte representing the based opcode value.
///
	case opcode
	
/// A series of bytes describing an argument for the opcode.
///
/// - Parameters:
///   - argument: The argument represented by this series of bytes.
///
	case argument(_ argument: Argument)
}

extension Byte: Codable {
	private enum CodingKeys: CodingKey {
		case type
		case value
	}
	
	public init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		switch try container.decode(String.self, forKey: .type) {
			case "opcode":
				self = .opcode
			case "argument":
				self = .argument(try container.decode(Argument.self, forKey: .value))
			default:
				throw OpcodeError.decodingFailed()
		}
	}
	
	public func encode(to encoder: Encoder) throws {
		var container = encoder.container(keyedBy: CodingKeys.self)
		switch self {
			case .opcode:
				try container.encode("opcode", forKey: .type)
			case .argument(let index):
				try container.encode("argument", forKey: .type)
				try container.encode(index, forKey: .value)
		}
	}
}

extension Byte: Sendable {
	
}
