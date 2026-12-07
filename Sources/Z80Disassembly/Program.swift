//
//  Program.swift
//  Z80Disassembly
//
//  Created by Matt Cox on 02/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Z80

/// Errors that can occur while parsing/disassembling a program.
public enum ProgramError: Error {
	case invalidOpcode(byte: UInt8, offset: Int)
	case unexpectedEndOfProgram(offset: Int, expectedByteCount: Int, remainingByteCount: Int)
	case invalidInstructionLength(offset: Int, length: Int)
}

extension ProgramError: Equatable {

}

extension ProgramError: Sendable {

}

/// A block of Z80 machine code that can be disassembled into assembly text.
///
public struct Program {
/// The program data.
///
	public let data: Data
	
/// Initialize the program from a data object.
///
	public init(data: Data) {
		self.data = data
	}
	
/// Initialize the program reading data from the provided URL.
///
/// - Parameters:
///   - url: The URL to read the program from.
///   - options: The reading options for reading the program from the URL.
///
	public init(contentsOf url: URL, options: Data.ReadingOptions = []) throws {
		self.data = try Data(contentsOf: url, options: options)
	}
}

extension Program: Disassembled {
	public var disassembled: String {
		get throws {
			var output: [String] = []
			var offset = 0
			
			while offset < data.count {
				let instructionOffset = offset
				let remainingByteCount = data.count - instructionOffset
				let byteCount = min(4, remainingByteCount)
				
				// Decode from the same 4-byte window the CPU uses, padding past
				// the end with zeros; the size check below catches an
				// instruction that runs off the end.
				func byte(_ index: Int) -> UInt8 {
					index < byteCount ? data[data.startIndex + instructionOffset + index] : 0
				}
				var localOffset = 0
				let opcode = Opcode(
					from: OpcodeWindow(byte(0), byte(1), byte(2), byte(3)),
					offset: &localOffset
				)
				if let byte = unknownByte(in: opcode) {
					throw ProgramError.invalidOpcode(byte: byte, offset: instructionOffset)
				}
				
				let size = opcode.size
				guard size > 0 else {
					throw ProgramError.invalidInstructionLength(offset: instructionOffset, length: size)
				}
				
				guard size <= remainingByteCount else {
					throw ProgramError.unexpectedEndOfProgram(
						offset: instructionOffset,
						expectedByteCount: size,
						remainingByteCount: remainingByteCount
					)
				}
				
				output.append(try opcode.disassembled)
				offset += size
			}
			
			return output.joined(separator: "\n")
		}
	}
}

private func unknownByte(in opcode: Opcode) -> UInt8? {
	switch opcode {
		case .unknown(let byte):
			return byte
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		case .DD(let prefixed):
			return unknownByte(in: prefixed)
		case .ED(let prefixed):
			return unknownByte(in: prefixed)
		case .FD(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: BitOpcode) -> UInt8? {
	if case .unknown(let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: ExtendedOpcode) -> UInt8? {
	if case .unknown(let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: IXOpcode) -> UInt8? {
	switch opcode {
		case .unknown:
			return nil
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: IYOpcode) -> UInt8? {
	switch opcode {
		case .unknown:
			return nil
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: IXBitOpcode) -> UInt8? {
	if case .unknown(displacement: _, byte: let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: IYBitOpcode) -> UInt8? {
	if case .unknown(displacement: _, byte: let byte) = opcode {
		return byte
	}
	return nil
}
