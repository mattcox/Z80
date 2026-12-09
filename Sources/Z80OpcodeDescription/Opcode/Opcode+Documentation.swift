//
//  Opcode+Documentation.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import StringBuilder

extension Opcode {
// Calculates a flag username from the flag name.
//
// - Parameters:
//   - name: The flag name.
//
// - Returns: The username for the flag.
//
	private func flagUsername(_ name: String) -> String {
		switch name {
			case "C":
				return "Carry (C)"
			case "H":
				return "Half Carry (H)"
			case "N":
				return "Add/Subtract (N)"
			case "PV":
				return "Parity/Overflow (PV)"
			case "S":
				return "Sign (S)"
			case "X":
				return "Bit 3 (X)"
			case "Y":
				return "Bit 5 (Y)"
			case "Z":
				return "Zero (Z)"
			default:
				assertionFailure("Unknown Flag")
				return "Unknown"
		}
	}

/// A string containing markdown in docc format providing documentation for
/// the opcode.
///
/// - Parameters:
///   - category: The category the opcode belongs to.
///
/// - Returns: The markdown.
///
	func docc(in category: Category) -> String {
		String {
			"# \(mnemonic)"
			""
			
			if let shortHelp = help.short {
				shortHelp
				
				""
			}
			
			"## Overview"
			
			""
			
			help.long
			
			""
			
			if let discussion = help.discussion {
				discussion
				""
			}
			
			if unofficial {
				"This is an undocumented instruction and is not necessarily part of the official Z80 instruction set."
				""
			}
			
			let bytes = category.opcodes
				.filter {
					$0.safeMnemonic == safeMnemonic
				}
				.map {
					"\(String(format:"%02X", $0.opcode))"
				}
				.joined(separator: ", ")
			
			"""
			| Bytes | Mnemonic | Cycles |
			| --- | --- | --- |
			| \(bytes) | \(mnemonic) | \(cycles) |
			"""
			
			""
			
			let sortedFlags = flags
				.map {
					(key: $0.key, value: $0.value)
				}
				.sorted {
					$0.key < $1.key
				}

			if sortedFlags.isEmpty == false {
				"""
				## Side Effects

				| Flag | Effect |
				| --- | --- |
				"""

				for flag in sortedFlags {
					"| \(flagUsername(flag.key)) | \(flag.value) |"
				}
			}
		}
	}
}
