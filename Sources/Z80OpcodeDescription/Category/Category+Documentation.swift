//
//  Category+Documentation.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 29/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import StringBuilder

extension Category {
/// A string containing markdown in docc format providing documentation for
/// the category, including links to each of the opcodes in the category.
///
	var docc: String {
		String {
			"# \(username)"
			
			""
			
			if let shortHelp = help.short {
				shortHelp
				
				""
			}
			
			"## Overview"
			
			""
			
			help.long
			
			if let discussion = help.discussion {
				""
				
				discussion
			}
		
			""
			
			"## Topics"
			
			""
			
			for opcode in self.uniqueOpcodes {
				"- <doc:\(opcode.mnemonic.replacingOccurrences(of: " ", with: "-"))>"
			}
		}
	}
}
