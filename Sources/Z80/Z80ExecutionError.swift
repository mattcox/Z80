//
//  Z80ExecutionError.swift
//  Z80
//
//  Created by Codex on 2026-03-30.
//

import Foundation

/// Runtime errors that can occur while executing Z80 instructions.
public enum Z80ExecutionError: Error {
	/// The decoded opcode is not implemented yet.
	case unimplementedOpcode(opcode: String, programCounter: UInt16)

	/// The opcode byte sequence does not map to a known instruction.
	case invalidOpcode(byte: UInt8, programCounter: UInt16)
}

extension Z80ExecutionError: CustomStringConvertible {
	public var description: String {
		switch self {
			case .unimplementedOpcode(let opcode, let programCounter):
				"Unimplemented opcode \(opcode) at PC=0x\(String(programCounter, radix: 16).uppercased())"
			case .invalidOpcode(let byte, let programCounter):
				"Invalid opcode 0x\(String(byte, radix: 16).uppercased()) at PC=0x\(String(programCounter, radix: 16).uppercased())"
		}
	}
}

extension Z80ExecutionError: Equatable {

}

extension Z80ExecutionError: Sendable {

}
