//
//  Opcode+Documentation.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import StringBuilder

extension Opcode {
/// A string containing markdown in docc format providing documentation for
/// the opcode.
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
			
			"""
			## Side Effects

			| Flag | Effect |
			| --- | --- |
			"""
			
			let sortedFlags = flags
				.map {
					(key: $0.key, value: $0.value)
				}
				.sorted {
					$0.key < $1.key
				}
	
			for flag in sortedFlags {
				"| \(flag.key) | \(flag.value) |"
			}
		}
	}
}
