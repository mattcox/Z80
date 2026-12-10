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

/// The name of an opcode's documentation article: its mnemonic, followed by
/// the category's name when an opcode in another category has the same
/// mnemonic, such as the `CB` prefix in the main, IX and IY opcodes. DocC
/// makes a page for each article from its name, so every article needs its
/// own.
///
/// - Parameters:
///   - opcode: The opcode.
///   - sharedMnemonics: The mnemonics found in more than one category, from
///   ``sharedMnemonics(in:)``.
///
/// - Returns: The article's name.
///
	public func articleName(for opcode: Opcode, sharedMnemonics: Set<String>) -> String {
		sharedMnemonics.contains(opcode.mnemonic) ? "\(opcode.mnemonic) (\(username))" : opcode.mnemonic
	}

/// The mnemonics found in more than one category, whose documentation
/// articles need the category in their names.
///
/// - Parameters:
///   - categories: Every category.
///
/// - Returns: The mnemonics.
///
	public static func sharedMnemonics(in categories: [Category]) -> Set<String> {
		var counts: [String: Int] = [:]
		for category in categories {
			for mnemonic in Set(category.opcodes.map(\.mnemonic)) {
				counts[mnemonic, default: 0] += 1
			}
		}
		return Set(counts.filter { $0.value > 1 }.keys)
	}
}
