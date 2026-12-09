//
//  Category.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

/// A category for opcodes.
///
/// Opcodes are sorted into categories, where each category represents a
/// set of related opcodes. For example all the opcodes in the same category
/// may have the same prefix bytes.
///
public struct Category {
/// Documentation describing the category of opcodes.
///
	public let help: Help

/// The name of the category.
///
	public let name: String
	
/// A list of opcode descriptions for the opcodes in this category.
///
	public let opcodes: [Opcode]

/// The prefix opcode that this category belongs to.
///
/// For example The `IX` opcode category is a sub-category of the main
/// opcodes, and can be accessed using the `DD` prefix.
///
	public let prefix: String?
	
/// A username for the category.
///
	public let username: String
	
/// Indicates if the opcode category includes a displacement byte.
///
	var includeDisplacementByte: Bool {
		(prefix ?? "").count >= 4
	}
}

extension Category: Codable {
	
}

extension Category: Sendable {
	
}

extension Category {
/// Opcodes can sometimes be duplicated where multiple bytes can map to
/// the same opcode.
///
/// This filters out duplicate opcodes to create a list of unique opcodes
/// where each mnemonic only appears once.
///
	public var uniqueOpcodes: [Opcode] {
		var written = Set<String>()
		var output: [Opcode] = []
		
		for opcode in self.opcodes {
			if written.contains(opcode.safeMnemonic) == false {
				written.insert(opcode.safeMnemonic)
				output.append(opcode)
			}
		}
		
		return output
	}
}
