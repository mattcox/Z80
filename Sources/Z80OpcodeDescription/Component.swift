//
//  Component.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// A component in the opcode mnemonic.
///
/// These can be combined to build an opcode mnemonic.
///
public enum Component {
/// The base opcode instruction.
///
/// - Parameters:
///   - name: The name of the instruction performed by the opcode.
///
	case instruction(_ name: String)
	
/// Some string value in the opcode mnemonic.
///
/// - Parameters:
///   - value: The string representing a series of characters in the
///   mnemonic.
///
	case string(_ value: String)

/// An argument in the opcode mnemnonic.
///
/// - Parameters:
///   - argument: The argument description.
///
	case argument(_ argument: Argument)
}

extension Component: Sendable {
	
}
